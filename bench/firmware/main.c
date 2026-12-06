// TS-2068 video digitizer: bench prototype firmware.
//
// A Raspberry Pi Pico 2 and a TVP5150 module with the 20-pin camera-style
// header (D0-D7, PCLK, HS, VS, FID, I2C). Grabs one NTSC field (8-bit 4:2:2,
// discrete syncs) with PIO + DMA and sends it over USB serial to
// bench/host/grab.py. A small command shell reads and writes the decoder's
// registers so its setup can be tuned at the bench.
//
// Wiring (see bench/README.md):
//   GP2..GP9  D0..D7            GP10 HS       GP11 PCLK
//   GP12 VS                     GP13 FID
//   GP16 SDA  GP17 SCL (I2C0)   GP18 RESETB, GP19 PDN (only if the board has them)
//   GP15 capture button to GND  GP25 on-board LED
//
// The module has no AVID pin, so each line is found from the HS edge plus a
// count of pixel clocks (the 'hs' setting); see capture.pio.
//
// Register values follow the Linux tvp5150 driver's parallel-bus setup.

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "pico/stdlib.h"
#include "hardware/pio.h"
#include "hardware/dma.h"
#include "hardware/i2c.h"
#include "hardware/pwm.h"
#include "hardware/clocks.h"
#include "hardware/vreg.h"
#include "capture.pio.h"

#define PIN_Y0      2
#define PIN_HS      10
#define PIN_PCLK    11
#define PIN_VSYNC   12
#define PIN_FID     13
#define PIN_BUTTON  15
#define PIN_SDA     16
#define PIN_SCL     17
#define PIN_RESETB  18
#define PIN_PDN     19
#define PIN_LED     25

#define BYTES_PER_LINE 1440         // 720 pixels of Cb Y Cr Y
#define MAX_LINES      262
#define BUF_BYTES      (MAX_LINES * BYTES_PER_LINE)
#define LINE_TOTAL     1716         // NTSC line at 27 MHz: 858 pixels x 2
#define WIDE_SKIP      120          // 'cap wide': most of the line, blanking included
#define WIDE_BYTES     1584
#define SYS_KHZ        200000       // PIO needs a few cycles per 27 MHz PCLK

static uint8_t field[BUF_BYTES] __attribute__((aligned(4)));
static uint8_t tvp_addr;            // 7-bit I2C address, 0x5C or 0x5D
static bool inv_pclk, inv_hs, inv_vsync;
static uint hs_skip = 244;          // HS leading edge to first active byte: a first guess, set with 'hs N'

// ---- I2C ----------------------------------------------------------------

static int tvp_read(uint8_t reg) {
    uint8_t v;
    if (i2c_write_blocking(i2c0, tvp_addr, &reg, 1, true) != 1) return -1;
    if (i2c_read_blocking(i2c0, tvp_addr, &v, 1, false) != 1) return -1;
    return v;
}

static bool tvp_write(uint8_t reg, uint8_t val) {
    uint8_t b[2] = { reg, val };
    return i2c_write_blocking(i2c0, tvp_addr, b, 2, false) == 2;
}

// ---- Decoder bring-up ---------------------------------------------------

static const uint8_t tvp_setup[][2] = {
    { 0x00, 0x00 },     // input: composite on AIP1A
    { 0x01, 0x15 },     // analog channel controls (driver default)
    { 0x02, 0x00 },     // operation mode
    { 0x04, 0x00 },     // autoswitch mask
    { 0x0F, 0x02 },     // shared pins: as the driver without an IRQ line
    { 0xC2, 0x04 },     // interrupt config: VDPOE
    { 0x1A, 0x0C },     // chroma processing 1
    { 0x1B, 0x54 },     // chroma processing 2
    { 0x28, 0x00 },     // video standard: auto
    { 0x0D, 0x40 },     // 8-bit 4:2:2 YCbCr, discrete syncs
    { 0x03, 0x6F },     // outputs on: YCbCr, syncs, clock (+ GPCL, INTREQ, VBLANK as the driver)
};

static bool tvp_init(void) {
    gpio_init(PIN_PDN);    gpio_set_dir(PIN_PDN, GPIO_OUT);    gpio_put(PIN_PDN, 0);
    gpio_init(PIN_RESETB); gpio_set_dir(PIN_RESETB, GPIO_OUT); gpio_put(PIN_RESETB, 0);
    sleep_ms(20);
    gpio_put(PIN_PDN, 1);           // power up
    sleep_ms(20);                   // supplies to reset
    gpio_put(PIN_RESETB, 0); sleep_us(10);
    gpio_put(PIN_RESETB, 1);        // end of reset
    sleep_ms(1);                    // reset to I2C active (200 us minimum)

    static const uint8_t addrs[] = { 0x5C, 0x5D };
    for (unsigned i = 0; i < sizeof addrs; i++) {
        tvp_addr = addrs[i];
        if (tvp_read(0x80) == 0x51) break;
        tvp_addr = 0;
    }
    if (!tvp_addr) return false;
    if (tvp_read(0x81) == 0x50 && tvp_read(0x82) == 0x04) tvp_write(0x30, 0x00);   // AM1: BT.656.4 timing
    for (unsigned i = 0; i < count_of(tvp_setup); i++) tvp_write(tvp_setup[i][0], tvp_setup[i][1]);
    return true;
}

// ---- Capture ------------------------------------------------------------

static PIO pio = pio0;
static uint sm, prog_offset;
static int dma_ch;

static void apply_polarity(void) {
    gpio_set_inover(PIN_PCLK,  inv_pclk  ? GPIO_OVERRIDE_INVERT : GPIO_OVERRIDE_NORMAL);
    gpio_set_inover(PIN_HS,    inv_hs    ? GPIO_OVERRIDE_INVERT : GPIO_OVERRIDE_NORMAL);
    gpio_set_inover(PIN_VSYNC, inv_vsync ? GPIO_OVERRIDE_INVERT : GPIO_OVERRIDE_NORMAL);
}

// Returns bytes captured: lines*bpl when complete, less on timeout.
static uint32_t capture(uint lines, uint skip, uint bpl, int *fid) {
    uint32_t words = lines * bpl / 4;
    pio_sm_set_enabled(pio, sm, false);
    pio_sm_clear_fifos(pio, sm);
    pio_sm_restart(pio, sm);
    pio_sm_exec(pio, sm, pio_encode_jmp(prog_offset));

    dma_channel_config c = dma_channel_get_default_config(dma_ch);
    channel_config_set_transfer_data_size(&c, DMA_SIZE_32);
    channel_config_set_read_increment(&c, false);
    channel_config_set_write_increment(&c, true);
    channel_config_set_dreq(&c, pio_get_dreq(pio, sm, false));
    dma_channel_configure(dma_ch, &c, field, &pio->rxf[sm], words, true);

    pio_sm_put(pio, sm, skip - 1);
    pio_sm_put(pio, sm, bpl - 1);
    pio_sm_set_enabled(pio, sm, true);

    absolute_time_t until = make_timeout_time_ms(250);     // about 15 fields
    while (dma_channel_is_busy(dma_ch) && !time_reached(until)) tight_loop_contents();
    *fid = gpio_get(PIN_FID);
    uint32_t left = dma_channel_hw_addr(dma_ch)->transfer_count;
    dma_channel_abort(dma_ch);
    pio_sm_set_enabled(pio, sm, false);
    return (words - left) * 4;
}

// ---- Probe: are the signals there? --------------------------------------

static void probe(void) {
    // PCLK rate: PWM slice in rising-edge counting mode on the B pin
    uint slice = pwm_gpio_to_slice_num(PIN_PCLK);
    pwm_config pc = pwm_get_default_config();
    pwm_config_set_clkdiv_mode(&pc, PWM_DIV_B_RISING);
    pwm_config_set_clkdiv(&pc, 1.f);
    pwm_init(slice, &pc, false);
    gpio_set_function(PIN_PCLK, GPIO_FUNC_PWM);
    pwm_set_counter(slice, 0);
    pwm_set_enabled(slice, true);
    sleep_us(1000);
    pwm_set_enabled(slice, false);
    uint32_t pclk = pwm_get_counter(slice);
    pio_gpio_init(pio, PIN_PCLK);
    apply_polarity();

    // Sync edges, counted by polling for 100 ms
    uint32_t n_hs = 0, n_vsync = 0, n_fid = 0;
    bool a = gpio_get(PIN_HS), v = gpio_get(PIN_VSYNC), f = gpio_get(PIN_FID);
    absolute_time_t until = make_timeout_time_ms(100);
    while (!time_reached(until)) {
        bool a2 = gpio_get(PIN_HS), v2 = gpio_get(PIN_VSYNC), f2 = gpio_get(PIN_FID);
        n_hs += a2 && !a; n_vsync += v2 && !v; n_fid += f2 != f;
        a = a2; v = v2; f = f2;
    }
    printf("PCLK  %lu.%03lu MHz (expect 27.000)\n", pclk / 1000, pclk % 1000);
    printf("HS    %lu Hz (expect ~15734 lines/s)\n", n_hs * 10);
    printf("VSYNC %lu Hz (expect ~60)\n", n_vsync * 10);
    printf("FID   %lu changes/s (expect ~60)\n", n_fid * 10);
}

// ---- Shell --------------------------------------------------------------

static void status(void) {
    int s[5];
    for (int i = 0; i < 5; i++) s[i] = tvp_read(0x88 + i);
    int lc = (tvp_read(0x84) << 8) | tvp_read(0x85);
    static const char *std[16] = { [1]="NTSC", [3]="PAL", [5]="PAL-M", [7]="PAL-N", [9]="NTSC-4.43", [11]="SECAM" };
    printf("status 88..8C: %02X %02X %02X %02X %02X  lines/frame %d  standard %s\n",
        s[0], s[1], s[2], s[3], s[4], lc, std[s[4] & 15] ? std[s[4] & 15] : "none/unknown");
    printf("polarity: pclk %s hs %s vs %s   hs skip %u bytes\n", inv_pclk?"inverted":"normal", inv_hs?"inverted":"normal", inv_vsync?"inverted":"normal", hs_skip);
}

static void help(void) {
    puts("id | st | probe | r RR | w RR VV | in comp|comp2|svideo | init\n"
         "pol pclk|hs|vs (toggle) | hs N (bytes from HS edge to active video)\n"
         "cap [lines] (binary field, 1440 bytes a line) | cap wide [lines] (1584 bytes from HS+120)");
}

static void command(char *line) {
    char *cmd = strtok(line, " \t");
    char *a1 = strtok(NULL, " \t"), *a2 = strtok(NULL, " \t");
    if (!cmd) return;
    if (!strcmp(cmd, "help")) help();
    else if (!strcmp(cmd, "init")) puts(tvp_init() ? "decoder ready" : "ERR no decoder on I2C (0x5C/0x5D)");
    else if (!strcmp(cmd, "id"))
        printf("addr 0x%02X  id %02X%02X  rom %02X%02X\n", tvp_addr, tvp_read(0x80), tvp_read(0x81), tvp_read(0x82), tvp_read(0x83));
    else if (!strcmp(cmd, "st")) status();
    else if (!strcmp(cmd, "probe")) probe();
    else if (!strcmp(cmd, "r") && a1) { int r = strtol(a1, 0, 16); printf("%02X = %02X\n", r, tvp_read(r)); }
    else if (!strcmp(cmd, "w") && a1 && a2) printf(tvp_write(strtol(a1, 0, 16), strtol(a2, 0, 16)) ? "ok\n" : "ERR\n");
    else if (!strcmp(cmd, "in") && a1) {
        int v = !strcmp(a1, "svideo") ? 1 : !strcmp(a1, "comp2") ? 2 : 0;
        tvp_write(0x00, v);
        printf("input %s\n", v == 1 ? "S-Video" : v == 2 ? "composite AIP1B" : "composite AIP1A");
    }
    else if (!strcmp(cmd, "pol") && a1) {
        if (!strcmp(a1, "pclk")) inv_pclk = !inv_pclk;
        else if (!strcmp(a1, "hs")) inv_hs = !inv_hs;
        else if (!strcmp(a1, "vs") || !strcmp(a1, "vsync")) inv_vsync = !inv_vsync;
        apply_polarity(); status();
    }
    else if (!strcmp(cmd, "hs") && a1) {
        uint v = atoi(a1);
        if (v >= 1 && v + BYTES_PER_LINE <= LINE_TOTAL - 32) hs_skip = v;
        else printf("ERR hs must be 1..%u\n", LINE_TOTAL - 32 - BYTES_PER_LINE);
        status();
    }
    else if (!strcmp(cmd, "cap")) {
        bool wide = a1 && !strcmp(a1, "wide");
        if (wide) a1 = a2;
        uint skip = wide ? WIDE_SKIP : hs_skip, bpl = wide ? WIDE_BYTES : BYTES_PER_LINE;
        uint maxl = BUF_BYTES / bpl;
        if (maxl > MAX_LINES) maxl = MAX_LINES;
        uint lines = a1 ? atoi(a1) : maxl;
        if (lines < 1 || lines > maxl) lines = maxl;
        int fid;
        gpio_put(PIN_LED, 1);
        uint32_t got = capture(lines, skip, bpl, &fid);
        gpio_put(PIN_LED, 0);
        // Header, then exactly lines*bpl bytes (the unfilled part is zero), then END
        if (got < lines * bpl) memset(field + got, 0, lines * bpl - got);
        printf("FIELD %u %u %d %lu %u\n", lines, bpl, fid, got, skip);
        fwrite(field, 1, lines * bpl, stdout);
        printf("\nEND\n");
        fflush(stdout);
    }
    else printf("? %s (help)\n", cmd);
}

int main(void) {
    vreg_set_voltage(VREG_VOLTAGE_1_15);
    sleep_ms(2);
    set_sys_clock_khz(SYS_KHZ, true);
    stdio_init_all();

    gpio_init(PIN_LED); gpio_set_dir(PIN_LED, GPIO_OUT);
    gpio_init(PIN_BUTTON); gpio_pull_up(PIN_BUTTON);
    gpio_init(PIN_FID);
    i2c_init(i2c0, 100 * 1000);
    gpio_set_function(PIN_SDA, GPIO_FUNC_I2C); gpio_set_function(PIN_SCL, GPIO_FUNC_I2C);
    gpio_pull_up(PIN_SDA); gpio_pull_up(PIN_SCL);

    sm = pio_claim_unused_sm(pio, true);
    prog_offset = pio_add_program(pio, &capture_program);
    capture_program_init(pio, sm, prog_offset, PIN_Y0);
    dma_ch = dma_claim_unused_channel(true);
    apply_polarity();

    bool ok = tvp_init();
    char line[64]; int n = 0;
    bool was_up = true;
    for (;;) {
        int ch = getchar_timeout_us(10000);
        if (ch == PICO_ERROR_TIMEOUT) {
            bool up = gpio_get(PIN_BUTTON);           // the capture button just says so; the host asks for the field
            if (!up && was_up) puts("BUTTON");
            was_up = up;
            static int greeted;
            if (stdio_usb_connected() && !greeted) { greeted = 1; printf("digibench ready, decoder %s\n", ok ? "found" : "NOT found"); }
            continue;
        }
        if (ch == '\r' || ch == '\n') { line[n] = 0; command(line); n = 0; }
        else if (n < (int)sizeof line - 1) line[n++] = ch;
    }
}
