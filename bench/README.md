# Bench prototype

Step 1 of the [order of work](../HARDWARE.md#12-order-of-work): a Raspberry Pi
Pico 2 wired to a TVP5150AM1 breakout, grabbing NTSC fields from a real camera
before any card is drawn. It answers these open questions from
[HARDWARE.md §11](../HARDWARE.md#11-open-questions):

- Can PIO capture the decoder's 27 MHz output reliably?
- What is the luma quality from a real camera? (These fields also become test
  pictures for the [ZEsarUX virtual board](../HARDWARE.md#3-legacy-mode-a-virtual-1987-board).)
- Which field line does the first active line land on? That sets the legacy
  framing.
- Is the GM7150 a drop-in for the TVP5150? Run the same firmware on a GM7150
  module.
- How much current do the decoder and MCU draw? That goes into the 5 V budget.

## Parts

| Part | Notes |
|---|---|
| Raspberry Pi Pico 2 (RP2350) | Any Pico 2 or Pico 2 W. |
| TVP5150 module | The common "TVP5150 module" sold as a video-to-DVP camera board for STM32 and FPGA, with a 20-pin (2 × 10) camera-style header: D0–D7, PCLK, HS, VS, FID, I2C, VCC and GND. It has no AVID, RESETB or PDN pins, so the firmware finds each line from the HS edge (see below) and the module resets itself at power-up. Check that it has its own 14.31818 MHz crystal and that VCC is 3.3 V. |
| NTSC composite camera | A small CCTV or car reversing camera with an RCA output is fine. A camcorder or DVD player through its composite out also works. |
| RCA lead, jumper wires, breadboard | Keep the data and clock wires short (under 10 cm) and add ground wires between the boards. |
| Optional | A momentary button (capture), a USB power meter, a logic analyser of 100 MHz or more for PCLK/HS. |

## Wiring

By the module's header pin number (pin 1 is VCC, odd pins on one row):

| Header pin | Signal | Pico 2 | | Header pin | Signal | Pico 2 |
|---|---|---|---|---|---|---|
| 1 | VCC | 3V3(OUT), pin 36 | | 2 | GND | GND, pin 38 |
| 3 | I2C_CLK | GP17 | | 4 | I2C_DAT | GP16 |
| 5 | VS | GP12 | | 6 | HS | GP10 |
| 7 | PCLK | GP11 | | 8 | XCLK | not connected |
| 9 | D7 | GP9 | | 10 | D6 | GP8 |
| 11 | D5 | GP7 | | 12 | D4 | GP6 |
| 13 | D3 | GP5 | | 14 | D2 | GP4 |
| 15 | D1 | GP3 | | 16 | D0 | GP2 |
| 17 | (none) | not connected | | 18 | FID | GP13 |
| 19 | INT | not connected | | 20 | ID | not connected |

Also wire a button from GP15 to GND, and add a second ground wire between the
boards (another Pico GND pin to the module's ground).

- **XCLK** is left open, as long as the module has its own 14.31818 MHz
  crystal. If it doesn't, the TVP5150 needs that clock from outside, and the
  Pico can't make it exactly, so choose a module with the crystal.
- **ID** is most likely the I2C address select. The firmware tries both
  addresses (0x5C and 0x5D), so it can stay open.
- **INT** is the decoder's interrupt or vertical-blank output. Nothing uses it.
- **VCC**: the module regulates its own 1.8 V core supply from this pin. If
  the board says 5 V, power it from VBUS (pin 40) instead. The data lines
  must still be 3.3 V.
- GP18 and GP19 still pulse reset and power-down at start-up, for a board
  that has those pins. Leave them unconnected here.

### Finding the line without AVID

The decoder's AVID pin marks active video exactly, but this module doesn't
bring it out. Instead the state machine waits for the HS edge and then counts
a fixed number of pixel-clock bytes (the sync pulse and back porch) before it
keeps 1440 bytes. That count is the **`hs`** setting. It starts at 244, a
first guess from the standard NTSC timing, and is measured once at the bench
(step 4 below). HS also runs through vertical blanking, so each capture starts
at the first line after vertical sync and holds the whole field (262 lines),
blanking included.

## Build and flash

    cd bench/firmware && mkdir -p build && cd build
    PICO_SDK_PATH=~/tools/pico-sdk-2.2.0 \
    PICO_TOOLCHAIN_PATH=~/tools/arm-gnu-toolchain-14.3.rel1-darwin-arm64-arm-none-eabi \
    cmake -G Ninja .. && ninja

Hold BOOTSEL while plugging the Pico in, then copy `digibench.uf2` to the
`RP2350` drive (or run `picotool load -x digibench.uf2`). The firmware runs
the RP2350 at 200 MHz, which gives about 7 cycles per pixel-clock byte.

## Bring-up

Talk to it with any serial terminal (`screen /dev/cu.usbmodem* 115200`) or
`bench/host/grab.py PORT --cmd "..."`.

1. **`id`** should show `id 5150 rom 0400` for a TVP5150AM1 (`rom 0300` or
   other values for older TVP5150 chips, which also work). `ERR no decoder`
   means the I2C wiring or power is wrong. Unplug the module's VCC for a
   moment to reset it, then type `init`.
2. **`probe`** with the camera connected should show PCLK 27.000 MHz, HS
   about 15,734 Hz, VSYNC about 60 Hz and FID about 60 changes a second. A zero
   points to the wire to check.
3. **`st`** dumps status registers 88–8C and the line count, and should report
   NTSC. `in svideo`, `in comp` and `in comp2` choose the input. Which of the
   decoder's inputs the module's RCA socket goes to isn't documented; try
   `in comp2` if `st` shows no signal.
4. **Measure the `hs` setting** with a bright, busy scene in front of the camera:

       bench/host/grab.py /dev/cu.usbmodem1101 --wide -o wide

   This takes 1584 bytes of every line, starting 120 bytes after the HS edge,
   so blanking shows on both sides of the picture. The tool finds where the
   picture starts and prints a line like `suggested setting:  hs 244`. Type
   that into the shell (`--cmd "hs 244"`). It lasts until the Pico is
   unplugged; note it down so it can go into the firmware.
5. **Grab a field:**

       bench/host/grab.py /dev/cu.usbmodem1101 -o test1

   This writes `test1-luma.pgm` (720 × 262, blanking included),
   `test1-color.png` and `test1-256x192.pgm` (the picture lines only). The
   tool works out which bytes are luma, line by line. It also reports any line
   that slipped a clock and on which captured line the picture starts. If the
   capture times out, the reply says how many bytes came in.
6. **If the picture is wrong:**
   - Torn or noisy: try `pol pclk` (sample on the other clock edge) and
     shorten the wires.
   - Every other line missing, or `probe` fine but the capture times out: try
     `pol hs` or `pol vs`.
   - Many lines slipped a clock: try `pol pclk`, then measure `hs` again.
   - Colours swapped (blue for red): move `hs` by 2.
   - Use `r`/`w` to try register changes, for example `w 03 6D` to clear the
     VBLANK bit. Note anything that helps, so it can go in the firmware's setup
     table.
7. **Run it through the 1989 software:** load the whole field into the
   emulator:

       DIGITIZER_IMAGE=test1-luma.pgm DIGITIZER_TOP=0 DIGITIZER_LINES=262 zesarux --machine TS2068

   Captured line 0 then stands for field line 0, and Videotex sees field lines
   55–246, cropped and enlarged as on the 1987 board. How many lines the
   decoder's VS edge sits from the true start of the field still has to be
   measured; it moves the picture up or down by that many lines. With the
   default framing, `test1-256x192.pgm` instead fills the screen exactly.

## What to record

- `id`, `probe` and `st` output, the module used (with a photo), and the camera.
- Any register or polarity changes that were needed, and the measured `hs`.
- A few `.raw` fields: a face, a grey scale or test card, and a dark scene.
  They go in `bench/samples/` and become test pictures.
- Supply current with the camera connected, from a USB meter.

## Files

- `firmware/`: Pico SDK 2.x project. `capture.pio` is the field-capture state
  machine and `main.c` is the decoder setup and USB shell. The register values
  follow the Linux `tvp5150` driver's parallel-bus (discrete-sync) setup.
- `host/grab.py`: capture or re-process a field (`--file x.raw`, with
  `--bpl 1584 --skip 120` for a wide one), and send shell commands.
