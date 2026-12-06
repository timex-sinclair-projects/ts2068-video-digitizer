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
| TVP5150AM1 module | Search "TVP5150 module". These are sold as video-to-DVP camera boards for STM32 and FPGA. It **must** break out YOUT0–7, the pixel clock (SCLK/PCLK), **AVID**, **VSYNC**, FID, SDA/SCL, RESETB and PDN, and run its I/O at 3.3 V. A board that brings out only data plus clock (embedded BT.656 sync) won't work with this firmware. I found no module with a published pinout, so check the silkscreen or the schematic before buying. |
| NTSC composite camera | A small CCTV or car reversing camera with an RCA output is fine. A camcorder or DVD player through its composite out also works. |
| RCA lead, jumper wires, breadboard | Keep the data and clock wires short (under 10 cm) and add ground wires between the boards. |
| Optional | A momentary button (capture), a USB power meter, a logic analyser of 100 MHz or more for PCLK/AVID. |

## Wiring

| Pico 2 | Module | | Pico 2 | Module |
|---|---|---|---|---|
| GP2–GP9 | YOUT0–YOUT7 | | GP16 | SDA |
| GP10 | AVID | | GP17 | SCL |
| GP11 | PCLK / SCLK | | GP18 | RESETB |
| GP12 | VSYNC | | GP19 | PDN |
| GP13 | FID | | GP15 | button to GND |
| 3V3(OUT) | 3.3 V in (if the module has no regulator of its own) | | GND | GND (two or more wires) |

Most modules have their own 1.8 V regulator and a 14.31818 MHz crystal. If
yours needs 1.8 V from outside, don't power it from the Pico.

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

1. **`id`** should show `id 5150 rom 0400` for a TVP5150AM1. `ERR no decoder`
   means the I2C wiring or power is wrong, or RESETB/PDN are not connected.
   `init` repeats the reset and setup.
2. **`probe`** with the camera connected should show PCLK 27.000 MHz, AVID
   about 15,734 Hz, VSYNC about 60 Hz and FID about 60 changes a second. A zero
   points to the wire to check.
3. **`st`** dumps status registers 88–8C and the line count, and should report
   NTSC. `in svideo`, `in comp` and `in comp2` choose the input.
4. **Grab a field:**

       bench/host/grab.py /dev/cu.usbmodem1101 -o test1

   This writes `test1-luma.pgm` (720 × 244), `test1-color.png` and
   `test1-256x192.pgm`. The tool works out which bytes are luma. If the
   capture times out, the reply says how many bytes came in.
5. **If the picture is wrong:**
   - Torn or noisy: try `pol pclk` (sample on the other clock edge) and
     shorten the wires.
   - Rolled or wrong start: try `pol vsync` or `pol avid`.
   - Use `r`/`w` to try register changes, for example `w 03 6D` to clear the
     VBLANK bit. Note anything that helps, so it can go in the firmware's setup
     table.
6. **Run it through the 1989 software:** load the field into the emulator
   with real-field framing:

       DIGITIZER_IMAGE=test1-luma.pgm DIGITIZER_TOP=21 DIGITIZER_LINES=244 zesarux --machine TS2068

   Videotex then sees field lines 55–246, so the picture is cropped and
   enlarged as on the 1987 board. With the default framing,
   `test1-256x192.pgm` instead fills the screen exactly. `DIGITIZER_TOP=21`
   assumes the first captured line is field line 21. Measuring that is one of
   the things this bench is for.

## What to record

- `id`, `probe` and `st` output, the module used (with a photo), and the camera.
- Any register or polarity changes that were needed.
- A few `.raw` fields: a face, a grey scale or test card, and a dark scene.
  They go in `bench/samples/` and become test pictures.
- Supply current with the camera connected, from a USB meter.

## Files

- `firmware/`: Pico SDK 2.x project. `capture.pio` is the field-capture state
  machine and `main.c` is the decoder setup and USB shell. The register values
  follow the Linux `tvp5150` driver's parallel-bus (discrete-sync) setup.
- `host/grab.py`: capture or re-process a field, and send shell commands.
