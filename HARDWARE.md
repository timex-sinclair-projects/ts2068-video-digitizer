# Hardware design (draft 1, 2026-12-06)

The board is a card for the 2068's expansion bus. It grabs a whole NTSC field in 1/60 s, or loads an image from microSD or USB. It then serves the image to the 2068 in two ways:

- **Legacy:** a perfect imitation of the 1987 board on port 0, so Eye By Night and Videotex run unmodified.
- **Native:** a fast port pair for new software.

[SPEC.md](SPEC.md) is the contract the board has to meet. This document is the plan for building it. Nothing has been captured in KiCad yet.

**Decided with David, 2026-12-06:**

- **Form factor:** an expansion-bus card, the TS-Pico v3 / Megabank shape.
- **Image files:** a microSD slot, plus the board appears as a USB drive.
- **Extras:** 8 MB PSRAM, a composite loop-through jack, an S-Video input and a capture button.

It follows the org's existing practice wherever it can:

| From | What is reused |
|---|---|
| Megabank | RP2350B, its core LDO instead of the switching regulator, JLCPCB surface-mount assembly, the tspico-hardware script pipeline, the `TS2068_EdgeConnector_2x32` footprint, the 130 × 56 mm body |
| TS-Pico v3 | the I/O read/write PIO approach (`io_snoop`, `io_drive`) |
| PicoCart | address and control lines straight into the RP2350's 5 V-tolerant pins, the 74LVC245 data buffer with DIR from /RD, diode-ORed bus and USB power |

## 1. Block diagram

```mermaid
flowchart LR
  subgraph IN[Video in]
    RCA1[RCA composite] --- LOOP[RCA loop-through]
    SV[Mini-DIN 4 S-Video]
  end
  RCA1 -->|75 Ω term, AC couple| TVP
  SV -->|Y| TVP
  SV -->|C| TVP
  TVP[TVP5150AM1<br/>NTSC decoder] -->|YOUT0-7, SCLK 27 MHz,<br/>AVID, VSYNC, FID| PIO1
  TVP <-->|I2C| MCU
  subgraph MCU[RP2350B]
    PIO1[PIO1: video capture]
    PIO0[PIO0: bus service]
    C0[core 0: USB, SD, files, processing]
    C1[core 1: legacy timing, registers]
  end
  PSRAM[8 MB PSRAM<br/>QSPI CS1] --- MCU
  FLASH[16 MB flash<br/>QSPI CS0] --- MCU
  SD[microSD, SPI1] --- MCU
  USB[USB-C<br/>MSC + CDC] --- MCU
  PIO0 -->|A0-A7, /IORQ /RD /WR /M1 /RESET| BUS
  PIO0 <-->|MD0-7| BUF[74LVC245] <-->|D0-D7| BUS[2068 expansion bus]
  BTN[Capture button] --- MCU
```

## 2. The bus interface

**Signals used.** Only the low address byte is decoded, as on the 1987 board and on every org card. The signals are:

- A0–A7
- D0–D7
- /IORQ, /RD, /WR
- /M1, because /IORQ with /M1 low is an interrupt acknowledge and must never be answered
- /RESET
- +5 V and GND

The card never touches memory cycles, /BE, BUSISO, /WAIT, /INT or /NMI, so it can sit in any extender slot with the switches in any position.

**Inputs** go straight to RP2350B GPIO0–20. These pins are 5 V tolerant while IOVDD is up, and PicoCart has proven this on the dock. If bench tests on the longer extender wiring show ringing, the fallback is Megabank's arrangement: 74LVC245s used one way. Footprints for them are not planned.

**The data path:**

| Part | Wiring | Notes |
|---|---|---|
| U2, 74LVC245APW at 3.3 V | A side to D0–D7, B side to MD0–MD7 (GPIO8–15), DIR = /RD | On a read the MCU drives the bus. On a write, the bus drives the MCU, so writes can be captured. |
| U3, 74LVC1G32 | `BUF_OE_n = DRV_n OR IORQ_n` | **The buffer can only drive during an I/O cycle**, whatever the firmware does. |
| R, 10 kΩ | pull-up on `DRV_n` | The buffer stays off through power-up, boot and crashes. |

**The read path.** PIO0 watches /IORQ, /RD, /M1 and A0–A7. On a read of a port it owns, it puts the byte on MD0–MD7 and pulls `DRV_n` low (side-set). It releases on /RD or /IORQ rising. A Z80 I/O read at 3.528 MHz leaves about 400 ns from /IORQ falling to data sampled, because of the automatic wait state. The v3 card's `io_drive` already meets this on a 2068.

**Ports:**

| Port | Mode | Use |
|---|---|---|
| **00h** | legacy | IN: bit 0 strobe/sync, bit 1 sample. OUT: bits 0–2 threshold code, bit 3 timer run/reset ([SPEC.md §2](SPEC.md#2-the-original-hardware-as-the-software-drives-it)). On by default. It can be switched off, because LarKen RAMdisk owners have hardware that answers OUT 00h–07h. |
| **7Bh / 7Fh** (default, configurable) | native | data / command-status pair. Chosen to avoid every port known to be used: 00–07 (LarKen, legacy), 0E/0F (TS-Pico), 1F/DF (Kempston), 8F/9F/AF/BF/BE (Oliger), F4–FF (2068, Megabank FC/FD). Both are odd (A0 = 1) and have A5 = 1, which also keeps them clear of partially decoded Spectrum-style devices. |

## 3. Legacy mode: a virtual 1987 board

The card does not replay a captured stream. It **runs the original board's timing in real time** from a stored frame, so the old software behaves exactly as it did with a camera, including each program's own framing constants.

**The virtual NTSC timeline** has 262 lines of 63.556 µs per field, about 59.94 fields per second, with field line *n* coming from line *n* of the decoder's captured field.

**The strobe** (IN bit 0, active low) has two shapes:

- **Every line:** low for 11 µs (programmable). Requirements read from the code, with T = 0.2834 µs at 3.528 MHz:
  - It must be longer than the polling loop (`IN; BIT 0; JR NZ` = 31 T ≈ 8.8 µs), so no line is missed.
  - It must be shorter than the gap between the two reads of the vsync test (≈ 77 T ≈ 21.8 µs), so a line strobe isn't taken for vsync.
  - It needs no other limit to avoid being counted twice: after a sample, the per-line work takes about 155 T ≈ 44 µs before the next poll, still inside the 63.6 µs line.
- **Vertical sync:** low continuously for 3 lines (≈ 190 µs). Both of the vsync test's reads see it.

**The sample** (IN bit 1): `luma[line][x] > threshold[code]`.

- `code` is the last OUT bits 0–2.
- `threshold[0..7]` is a register table. It has presets for *ascending*, *descending* and *bit-swapped 0↔2*, so both Eye By Night and Videotex work ([SPEC.md §3](SPEC.md#3-the-inverted-levels-question)), plus a brightness offset that stands in for the old BRIGHT knob.
- `x = x0 + (fields since the last bit-3 reset) × stretch`, standing in for the LM556 timer and the STRETCH knob. Videotex skips 95 vsyncs and then waits for one more before its first column, so its column *k* samples the (96 + *k*)th field after the reset. By default x0 puts that first column at the left edge of active video, and 256 columns cover the full 720-sample active line (stretch 2.8125 samples per field). Eye By Night skips 100, so it frames the picture 5 columns further right.

**Which frame:** by default the card **freezes the field at the bit-3 reset that starts a capture**. That gives a clean picture even from a moving camera, and the four Videotex scans match exactly instead of drifting. A *live* setting samples the field as it arrives, the way the 1987 board did. The capture button also freezes.

**Proven in the emulator.** This model is in ZEsarUX ([zesarux-tspico](https://github.com/timex-sinclair-projects/zesarux-tspico), branch `digitizer-legacy`, `DIGITIZER.md`), fed a still picture. `re/py/legacy_check.py` runs the unmodified 1989 code against it and compares every pixel with the Python models:

- Videotex: all four capture scans and the merged master have 0 differences. A picture made from the sample capture JEFF01 comes back as JEFF01 exactly.
- Eye By Night: a single scan has 0 differences, framed 5 columns right and 11 lines up from Videotex by its own constants (100 fields, vsync delay 150). The 8-level menu B scan also has 0 differences with either ladder order.
- Videotex's first screen row is field line 55 (vsync at lines 0–2, then its 3.4 ms delay). The emulator uses that as the default picture top, so a 256 × 192 picture comes through Videotex pixel for pixel. On the card, the same numbers set where the decoder's field lands.

![Emulator proof](docs/img/legacy-emulator-proof.png)

*Top: Eye By Night menu B on a grey ramp. On the left the ladder runs as in the schematic and the picture goes almost black: the "inverted levels". On the right the ladder is reversed and the ramp is correct. Bottom: the Videotex master from four scans, identical to JEFF01; an Eye By Night single scan, with its own framing (the black band is above the picture).*

## 4. Native mode (outline; the full register map belongs in the firmware spec)

Port 7Fh takes commands and returns status. Port 7Bh streams data with auto-increment, so `INIR`/`OTIR` move 256 bytes per instruction. 6144 bytes take about 37 ms.

| Command | Effect |
|---|---|
| `LIVE` / `FREEZE` | run or stop the capture |
| `SOURCE` | composite, S-Video, or a file |
| `LEVELS` | auto, or set black/white points |
| `GET_BITMAP n` | 6144 bytes in screen order: threshold, 8-level dither (Eye By Night), 13 Videotex greyscales, ordered or error diffusion. `INIR` straight to 4000h. Repeat for a live viewfinder at about 10–15 frames per second. |
| `GET_MASTER` | 24576-byte Videotex `.CM`, with or without the pair quirk |
| `GET_LUMA` | 256 × 192 × 8 bits |
| `GET_HIRES` | 512 × 192, for 2068 64-column mode |
| `GET_HICOLOR` | 8 × 1 attribute mode |
| `GET_3D d,inv,pal` | a Video 3-D render, done on the card in milliseconds instead of 2 minutes |
| `FILE_LIST`, `FILE_LOAD name`, `FILE_SAVE name` | microSD or the USB drive. Saves can be `.CM`, `.CF`, `.SCR` or `.PNG`. |

The Z80 versions of the processing also stay possible, operating on data fetched from the card. That's a software decision, not a hardware one.

## 5. Video input

**Decoder: TI TVP5150AM1** (TQFP-32, 0.8 mm pitch). It does NTSC/PAL with adaptive comb filtering, AGC, and I2C brightness, contrast and hue. Output is 8-bit 4:2:2 at 27 MHz, with discrete syncs available. It runs from a 14.31818 MHz crystal. JLCPCB has 1,155 in stock as TVP5150AM1PBSR (C10013). The second source is the **GM7150** (Gatemode, C56123880: 2,990 in stock), sold as a TVP5150 drop-in. Its pin and register compatibility must be checked against the datasheet before it is put on the BOM.

**Inputs.** The TVP5150 has two analog inputs, AIP1A and AIP1B: either two composite inputs or one S-Video.

| Jack | Wiring |
|---|---|
| J3, RCA composite | to node `VIN_A` → AIP1A |
| J5, Mini-DIN 4 S-Video, Y | also to `VIN_A` |
| J5, S-Video, C | to `VIN_C` → AIP1B, with its own 75 Ω termination |
| J4, RCA loop-through | in parallel with J3 |

- **Plug in one source at a time.** Firmware picks composite or S-Video by I2C and can auto-detect by trying both for lock.
- `VIN_A` has **one** 75 Ω termination, through **SW2**, a slide switch labelled TERM ON / OFF. Turn it off when a monitor on the loop-through jack provides the termination.
- Each input follows TI's reference circuit: 75 Ω termination, 0.1 µF AC coupling into AIP1x (the TVP5150 clamps internally), and a series resistor and anti-alias filter as on TI's EVM. The values come from the datasheet at capture time.
- Each jack's signal pin gets a TPD1E10B06 ESD diode.

**To the RP2350B.** YOUT0–7, SCLK, AVID, VSYNC and FID go to GPIO24–35, which sit in PIO1's 32-pin window (GPIOBASE 16). PIO1 waits for AVID, keeps only the luma bytes, and pushes 32-bit words to DMA. That is 720 luma samples × about 240 active lines ≈ 173 KB per field in SRAM, with the previous field held in PSRAM.

The SparkFun report of RP2350 PIO trouble at OV5640 speeds is about a faster sensor. 27 MHz is about 9 PIO cycles per byte at 250 MHz, but it **must be checked on the bench first**. The fallback is to sample on the other clock edge, or to capture every byte by DMA and drop chroma in software.

## 6. MCU, memory, storage, USB

| Part | Choice | Notes |
|---|---|---|
| MCU | RP2350B, QFN-80 (C42415655, 6,842 in stock) | 48 GPIOs needed (§7). Core supply from an ME6211C12 LDO, VREG_LX open, VREG_FB to ground: Megabank's decided arrangement. 12 MHz crystal as on PicoCart. |
| Flash | W25Q128JVSIQ, 16 MB, QSPI CS0 (C97521, **basic part**, 85,284 in stock) | Firmware plus an internal FAT area used when no card is fitted. |
| PSRAM | APS6404L-3SQR, 8 MB, QSPI CS1 on GPIO47 (C5333729, 1,925 in stock) | Frame store: frozen field, previous field, overlay source, Video 3-D result. |
| microSD | push-push socket TF-01A (C91145, 95,425 in stock), SPI1 on GPIO40–43, card detect on GPIO39 | FAT32/exFAT. SPI is plenty for 6–175 KB images. |
| USB | USB-C 16-pin (C5178539), USBLC6-2SC6 ESD, 5.1 kΩ CC pull-downs, 27 Ω series | MSC exposes the microSD card (or the internal area); CDC is the console. Firmware updates through BOOTSEL. |

## 7. GPIO map

| GPIO | Net | Dir | Notes |
|---|---|---|---|
| 0–7 | A0–A7 | in | 5 V tolerant, straight from the bus |
| 8–15 | MD0–MD7 | bi | U2 B side |
| 16 | IORQ_n | in | |
| 17 | RD_n | in | also U2 DIR |
| 18 | WR_n | in | |
| 19 | M1_n | in | |
| 20 | RESET_n | in | clears the legacy and native registers |
| 21 | DRV_n | out | to U3, 10 kΩ pull-up |
| 22 | UART_TX | out | test pad, debug |
| 23 | TVP_PDN | out | decoder power-down; 10 kΩ pull-down keeps the decoder off until firmware runs |
| 24–31 | YOUT0–YOUT7 | in | PIO1 |
| 32 | VSCLK | in | 27 MHz pixel clock |
| 33 | AVID | in | active video |
| 34 | VSYNC | in | |
| 35 | FID | in | field ID |
| 36 | I2C0_SDA | bi | TVP5150, 2.2 kΩ pull-up |
| 37 | I2C0_SCL | out | 2.2 kΩ pull-up |
| 38 | TVP_RESET_n | out | |
| 39 | SD_CD_n | in | internal pull-up |
| 40 | SD_MISO | in | SPI1 RX |
| 41 | SD_CS_n | out | SPI1 CSn |
| 42 | SD_SCK | out | SPI1 SCK |
| 43 | SD_MOSI | out | SPI1 TX |
| 44 | BUS5V_SENSE | ADC4 | 10 k/15 k divider from bus +5 V. Tells bus power from USB-only (PicoCart's `DOCK_SENSE`). |
| 45 | CAPTURE_n | in | button to GND |
| 46 | LED | out | |
| 47 | PSRAM_CS_n | out | QMI XIP_CS1 |

That is all 48 pins. GPIO40–47 are not 5 V tolerant, and no bus signal goes near them.

## 8. Power

| Rail | Source | Load (estimated, to be measured) |
|---|---|---|
| `5V_INT` | bus +5 V and USB VBUS, each through a B5819W Schottky (PicoCart sheet 5) | |
| 3V3 | AP2112K-3.3 (600 mA) | RP2350B IO, flash, PSRAM, microSD (up to ~100 mA writing), TVP5150 IOVDD, buffers |
| 1V2 | ME6211C12 from 3V3 | RP2350B core, about 40–60 mA at 250 MHz |
| 1V8 | ME6211C18 (C236671) from 3V3, then ferrite-split into `1V8_A` (AVDD, PLL) and `1V8_D` (DVDD) | TVP5150, about 115 mW ≈ 65 mA |

The peak draw is roughly 250 mA from 5 V. **Open question:** how much 5 V the 2068's expansion bus has to spare with TS-Pico v3, PicoVideo and Megabank fitted. USB-C can power the card on its own, and the diode-OR takes whichever supply is higher.

## 9. Board

- **Body and edge:** the v3/Megabank body, 130 × 56 mm, with the `TS2068_EdgeConnector_2x32` tongue. Hard gold or ENIG, 30° bevel.
- **Stackup:** 4 layers, JLC04161H-7628, GND and 3V3 planes inside.
- **Top edge**, facing out of the extender: RCA composite, RCA loop-through, mini-DIN S-Video, USB-C, microSD, the capture button, the TERM switch and the LED.
- **Analog section:** jacks, termination, coupling caps and the TVP5150 sit together at one end. The input traces are short and run over unbroken ground, with no digital traces crossing them. The TVP5150's 27 MHz output bus runs as a short, length-matched group straight to GPIO24–35.
- **Layout copied from Megabank:** the RP2350B cluster (crystal, LDO, QSPI), so its pre-routes carry over.
- **Design flow:** tspico-hardware's script pipeline, as on Megabank: `gen_<sheet>.py`, `parts.py`, `gen_board.py`, `gen_layout.py`, then `flow.py` with Freerouting, `check.sh` and `gen_fab.py`.

Planned sheets:

1. root
2. bus interface (J1, U2, U3)
3. MCU (RP2350B, crystal, core LDO, SWD, BOOTSEL)
4. memory and storage (flash, PSRAM, microSD)
5. video input (jacks, TVP5150, 14.318 MHz crystal, 1V8 rails)
6. power and USB-C
7. controls (button, LED, TERM switch, test pads)

## 10. Bill of materials (candidates, JLCPCB stock on 2026-12-06)

| Function | Part | LCSC | Stock | Notes |
|---|---|---|---|---|
| Video decoder | TVP5150AM1PBSR | C10013 | 1,155 | |
| Decoder, 2nd source | GM7150YA | C56123880 | 2,990 | verify compatibility first |
| Decoder crystal | 14.31818 MHz 3225 | C34748 | 8,780 | load capacitance per the TVP5150 datasheet |
| MCU | RP2350B | C42415655 | 6,842 | |
| MCU crystal | 12 MHz 3225, CL 12 pF | C70565 | (PicoCart) | |
| Flash | W25Q128JVSIQ | C97521 | 85,284 | basic part |
| PSRAM | APS6404L-3SQR-SN | C5333729 | 1,925 | |
| Data buffer | 74LVC245APW | C6082 | 168,937 | |
| Buffer gate | 74LVC1G32 | (Megabank: C10096) | | |
| 3V3 regulator | AP2112K-3.3 | C51118 | (PicoCart) | |
| 1V2 regulator | ME6211C12M5G-N | C236672 | 27,076 | |
| 1V8 regulator | ME6211C18M5G-N | C236671 | 45,441 | |
| Power OR | B5819W ×2 | C8598 | basic | |
| USB-C | HX TYPE-C 16PIN | C5178539 | 64,842 | |
| USB ESD | USBLC6-2SC6 | C7519 | | |
| Video ESD | TPD1E10B06DPYR ×3 | C48260 | 299,921 | |
| microSD | TF-01A push-push | C91145 | 95,425 | |
| Termination | 75 Ω 0603 ×2 | C4275 | basic | |
| Button | TS-1187A-C-J-B | C318885 | 2,343 | as on PicoCart |
| **RCA jacks ×2** | right-angle PCB RCA (e.g. CUI RCJ-0xx) | C4991609 (RCJ-025) | 128 | **through-hole; JLCPCB's search barely lists RCA parts. Hand-fit, or use JLCPCB through-hole assembly** |
| **Mini-DIN 4** | CUI MD-40SM, right angle | C6224745 | 10 | **through-hole, thin stock: DigiKey fallback** |
| TERM switch | SMD slide (Megabank's write-protect switch part) | | | |

There are about 18 Extended parts, each with a JLCPCB loading fee. The three through-hole jacks are the only parts that may need hand soldering.

## 11. Open questions

1. **What drives IN 00h on a bare 2068?** If the SCLD answers any port with A0 = 0, reads of port 00h collide with the keyboard port. The 1987 board's 74LS244 fought the same way and worked, but measure it before deciding (the test: `PRINT IN 0` with keys held). The v3 card answering `IN 0Eh` (also A0 = 0) suggests the SCLD decodes more fully.
2. Can PIO capture 27 MHz BT.656 reliably on the RP2350B (§5)? Test first on a TVP5150 breakout board wired to a Pico 2.
3. Is the GM7150 truly a drop-in (pins, registers, I2C address)?
4. How much 5 V can the expansion bus supply alongside the other cards (§8)?
5. Will address and control lines straight to GPIO (no buffers) behave on the TS2068_Extender's longer traces?
6. Sourcing for the RCA and mini-DIN jacks, and whether JLCPCB's through-hole assembly is worth it for three jacks.
7. Do the native ports 7Bh/7Fh clash with anything in a full port map, including the LarKen, AERCO and Zebra disk interfaces and the PicoVideo PLD?
8. ~~Legacy timing (§3) is derived from the code. Prove it in ZEsarUX before hardware.~~ Done: see §3, 0 pixel differences in both programs. What's left is the board's real strobe and vsync widths, which only a bench prototype or a surviving board can show.

## 12. Order of work

1. **Bench prototype from modules:** a Pico 2 plus a TVP5150 breakout board. This proves the 27 MHz PIO capture, I2C setup and luma quality from a real NTSC camera, and gives sample fields for everything else. Firmware, host tool and bring-up steps are in [bench/](bench/README.md); it builds, and is waiting for hardware.
2. **ZEsarUX virtual board:** port 0 legacy mode. Done with still pictures (§3); next, drive it from the prototype's sample fields.
3. **Native-mode firmware spec:** register map, commands, file formats.
4. **KiCad capture and layout** with the Megabank pipeline, then DRC/ERC, JLCPCB pricing and order.
5. Bring-up on a 2068, then a 2068 software driver for native mode.
