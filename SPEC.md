# TS2068 video digitizer, rebuilt: what the original software does

This is the reverse-engineered specification of the 1986–1989 TS2068 video digitizer software. It is the feature target for a modern frame-grabbing replacement.
Everything below comes from the code itself, which was disassembled from the Larken program disk archived on timexsinclair.com (computer_media #72952). The rendering behaviour was then checked **pixel-for-pixel against the original machine code running in ZEsarUX**. Where something was only read from the code and not run, it is marked *(read, not run)*.

Reference models in Python, all verified, are in `re/py/`:

| File | Reproduces | Verified against original code |
|---|---|---|
| `videotex.py` | master-file format, capture combine (`cnvt`), 13 greyscale renders (`pict`), filter (`clen`) | all 13 settings: 0 pixel differences; filter: 0 differences |
| `video3d.py` | the whole Video 3-D render, including colour attributes | 5 runs (2 real captures × 3 modes, 2 synthetic tests): 0 pixel and 0 attribute differences |

## 1. Who wrote what

| Program | Author | Notes |
|---|---|---|
| **Eye By Night** (`EYBYNI.B1` + `EYE800.C1`, 8 K at 38912) | **Eric Michaud**, Toronto T/S Users Club. Published as "Digital Imagizing" in *Sinc-Link* Jan/Feb and Mar/Apr 1987 | The digitizer board design is also his. SMUG (Milwaukee) produced the PCB in 1988–89 and shipped this software; the disk copy is a 1989 SMUG/Larken build with a new menu. |
| **Videotex** v1.0 (`VIDEOT.B1` + `VDTEXT.C1`, 1,234 bytes at 63488) | John McMichael, 1989 | Reuses Michaud's scan loop and clean routine almost byte-for-byte, with different position constants. |
| **Video 3-D** v1.0 (`VIDO3D.B1` + `VIDO3D.C1`, 1,280 bytes at 63488) | John McMichael, 1989 | The machine code is **compiled BASIC** (integer compiler, ROM calls). |
| VideoCopy | John McMichael | Okimate 20 colour printing. **Not on the disk.** |
| Larken adaptations, colour menus | Robert Shade | The `.B1` files. The `.BW` files look like William J. Pedersen's working copies. |
| `ANLYZR.BW` "WIDJUP image capture analyzer" | probably Pedersen | Histogram of a master file. |

## 2. The original hardware, as the software drives it

Everything goes through **I/O port 0** (Michaud: "this could easily be changed").

**OUT (0)**

| Bit | Function |
|---|---|
| 0–2 | Threshold code 0–7. It drives a 33K/15K/6.8K resistor ladder into the reference input of the LM311 video comparator. |
| 3 | Run/restart the per-frame sample timer. Set for the whole capture; a set-then-clear pulse resets it (`FIXX`). |
| 4–7 | Unused. Sync-meter mode writes `FF`. |

Michaud's Part 2 article says "resetting **bit 4** restarts the timer". Every routine in all three programs actually uses **bit 3** (value 8).

**IN (0)**

| Bit | Meaning |
|---|---|
| 0 | Line strobe / sync, active low. A low that is still low ~18 µs later is taken as vertical sync. |
| 1 | Comparator sample. **1 = brighter than the reference → drawn as paper (white); 0 = ink.** |

Michaud's article says "a one meaning black"; the code treats 1 as white. The sample captures look correct (a positive face), so the code is right and the article is wrong.

**How a picture is captured.** The board's LM556 timer moves the sampling point one step later on each frame. The STRETCH knob sets the step size, which is the horizontal scale. The Z80 waits for vertical sync, waits a fixed delay, then reads one sample on each of the next 192 lines. So **one 1-pixel column is captured per frame**:

```
DI; OUT (0), code|8
skip N frames                     ; horizontal position: Eye By Night N=100 (poke 39311), Videotex N=95
for col = 0..255:                 ; 256 frames, ~4.3 s
    wait vsync, delay D            ; vertical position: Eye By Night D≈4×150 loops (poke 39417), Videotex 4×187
    for row = 0..191: wait strobe low; pixel(col,row) = (IN(0) bit1) ? paper : ink
OUT (0), 0; ~0.3 s settle; EI
```

One full single-threshold capture takes about (95 + 256) / 60 ≈ 5.9 s. The "L/R" and "U/D" values in the Eye By Night *Set image scan position* option are exactly N and D.

## 3. The "inverted levels" question

Two programs, written for the same board, **disagree about which way the threshold codes run**:

- **Videotex** scans codes 4 → 5 → 6 → 7 and keeps, for each pixel, the *last* scan in which it was white. That only produces a grey ramp if **a higher code means fewer white pixels** (a higher comparator reference). This is what the published schematic does when the ladder sums into the comparator's reference input. The sample captures prove the real board behaved this way: they contain pixels of value 3 (white only on scan 1), which could not exist if the codes ran the other way.
- **Eye By Night** scans codes 7 → 0 and ANDs each scan with a dither pattern whose density *rises* with the code. Code 7 gets the densest pattern, 49/56 pixels. That only works if **code 7 has the fewest ink pixels**, which is the opposite direction. On a board that follows the schematic, the most-ink scan gets the darkest pattern and the picture goes black.

Curt Carlson described exactly this in *Mile High* (timexsinclair.com #45036, #45039). The original software "starts out with the darkest image level and adds each lighter image… like trying to draw with a black marker on black paper". He swapped the first and third resistors to suit Eye By Night, found Videotex then broke, and built a switch to choose between them. His first fix (#45036) was an inverter with a reversed resistor array, which is a true reversal. Swapping the 33K and 6.8K resistors by itself does not reverse the order; it scrambles it to 0,4,2,6,1,5,3,7. That may be why he reports variable results.

The archive also has three documentation slips, all in the same family: the bit 4 / bit 3 confusion and the 1 = black / 1 = white confusion in Michaud's article, and `ANLYZR.BW` histogramming `255 − PEEK`.

**Design consequence:** the new board must have a register-selectable threshold-code order, at least *ascending*, *descending* and *bit-swapped 0↔2*, so both programs, and modified boards, work without hardware changes.

## 4. Eye By Night (Michaud; 1989 SMUG menu)

![menu](docs/img/eye-by-night-menu.png)

Entry points (`EYE800.C1` at 38912; the first 384 bytes are a 192-entry screen-row address table):

| Menu | Routine | What it does |
|---|---|---|
| A Image sync & threshold | `SYNC` 0x9A50 | Live **sync meter** (OUT / IN / SYNC) that times the strobe on port 0 bit 0. A cursor picks which of the 8 threshold levels are enabled; the bit mask is at 0x9A01 (default `0x80` = level 7 only). It is laid out DARK → LIGHT. *(read, not run)* |
| B Individual image scan | `SCAN` 0xA0A0 | For each enabled level, highest first: capture at that threshold code, with the start frame shifted by +level (one pixel per level, a skew correction), AND the result with the level's dither pattern and OR it into a buffer at 0x8000. SPACE aborts. One enabled level = a plain high-contrast scan. |
| C Multiple image scans | `HCON` 0x9980 | Repeats single-threshold live scans until a key is pressed (a viewfinder). |
| D View | `VIEW` 0x9D2A | Copies the buffer at 0x8000 to the screen. `STOR` 0x9D36 does the reverse. |
| E Clean | `CLEA` 0x9DDA | Removes isolated ink pixels. Same routine as Videotex's filter (§5.5). |
| F Horizontal flip | `HORF` 0x9A10 | Reverses the bits of every byte, then the byte order of each row. |
| G Vertical flip | `VERF` 0x9D45 | Swaps rows top↔bottom through the row table. |
| H Invert | `INVT` 0x9D15 | XORs the 6144-byte bitmap with FF. |
| I Set scan position | BASIC 1800 | POKEs L/R (39311 = frames skipped) and U/D (39417 = vsync delay). |
| J/K Save/Load | BASIC | SCREEN$ as `xxxxxx.CF`. |
| N/O Small / full-page print | `ZPRINT.C1` 64006 / 64009 | Not decoded. |
| (no menu item) Cut & paste | `CUTP` 0x9EDE | Still in the code but dropped from the 1989 menu. Box-select on the stored image, takes a fresh live scan, combines the two (Michaud: "cut and pasting from one image to another"). *(partly read)* |

**Eight-level dither patterns.** Eight bytes per level are stored at 0xA130 and **7 rows are used**, so the pattern repeats every 7 rows by 8 columns. That irregular period is the "fabric-like texture" Carlson complained about. Density in pixels out of 56: level 0 = 2, 1 = 7, 2 = 13, 3 = 21, 4 = 28, 5 = 35, 6 = 41, 7 = 49. The exact bytes are in `re/bin/EYE800.C1.bin` at offset 0x930.

## 5. Videotex (McMichael)

![menu](docs/img/videotex-menu.png)

### 5.1 Memory map (`VDTEXT.C1` at 63488 = 0xF800)

| Address | BASIC name | Contents |
|---|---|---|
| F800–F97F | n/a | row address table |
| F980 | `scan` | capture one bitmap to the screen; threshold code at F982 (`brlv`) |
| F9FF | init | pulse timer reset |
| FA0D | `cler` | zero the master file (24,576 bytes at 0x9800) |
| FA20 | `cnvt` | merge the screen into the master; values are self-modified at FA38/FA40/FA44 (`pok1-3`) |
| FA69 | `invt` | invert screen |
| FA7A | `horf` | horizontal flip of screen |
| FAB5 | `pict` | render master → screen; parameters at FABB/FABD/FB05 (`pok4-6`) |
| FBC9–FBED | `glev` table | 13 × 3 bytes |
| FBF0 | `copy` | ROM COPY to the TS2040 |
| FBF6 / FC02 | `bwst` / `bwld` | save / restore the screen at 0x7D00 |
| FC0E | `char` | build a bold font at 0xFD00 and point CHARS at it |
| FC2B | `clen` | filter |

### 5.2 Capture (menu C)

1. Clear the master file.
2. For scans n = 1…4: capture at threshold code **n + 3** (4, 5, 6, 7). Optionally run the filter on the scan (menu C → F toggles this). Merge with value **v = 4n − 1** (3, 7, 11, 15).

**B Brightness adjust** alternates live scans at code 4 and code 7, the first and last capture levels, so the user can set the camera iris or the board's BRIGHT knob until both look usable.

### 5.3 The master file (`.CM`, 24,576 bytes, loaded at 38912)

- **Column-major:** byte `x*96 + y/2` holds pixel (x, y) in the high nibble and (x, y+1) in the low nibble. That is 4 bits per pixel, 256 × 192.
- Values written by a capture: **0** (ink in all 4 scans) and **3, 7, 11, 15** (white up to scan 1…4).
- **The pair quirk:** `cnvt` works on vertical pixel pairs. If both are ink, the byte is left alone. If either is white, the whole byte is rewritten with the current value for the white pixel and **0** for an ink pixel. A pixel that was white in an earlier scan is therefore reset to black when its partner is still white and it isn't. In the three sample captures, no byte has two different non-zero nibbles, which confirms this. A faithful re-implementation must reproduce it (`videotex.capture`). A "fixed" mode should keep the pixel's earlier value instead.

### 5.4 Greyscale view (menu V, slider 0–C with keys 5/8, default 6)

![settings](docs/img/videotex-greyscale-settings.png)

Each setting is `(d, c, mode)`:

| # | 0 | 1 | 2 | 3 | 4 | 5 | **6** | 7 | 8 | 9 | A | B | C |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| d | 3 | 1 | 2 | 3 | 1 | 2 | 3 | 4 | 5 | 9 | 10 | 11 | 3 |
| c | 12 | 4 | 5 | 6 | 10 | 11 | 12 | 13 | 14 | 12 | 13 | 14 | 12 |
| mode | 0 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 7 | 14 |

- **mode 7 (five tones):** step s = (c − d)/3; thresholds t1 = d, t2 = d + s, t3 = d + 2s, t4 = c.
  - v < t1: black
  - [t1, t2): 75 %
  - [t2, t3): 50 %
  - [t3, t4): 25 %
  - v ≥ t4: white

  The dither is a 2 × 2 ordered pattern taken from the bits of `A8h` (even x) and `D0h` (odd x). Even rows use bits 7/5/3, odd rows bits 6/4/2. In (row, col) parity terms: 75 % is ink except (odd, even); 50 % is ink at (even, even) and (odd, odd); 25 % is ink at (even, even) only.
- **modes 0 and 14 (end stops):** v < mode → black; v = mode → checkerboard (ink where x + y is odd); otherwise white. Setting 0 is the lightest, C the darkest.
- The view keys work on the **screen** copy, not the master: **I** invert, **H** horizontal flip, **F** filter, **S** save SCREEN$ (`.CF`), **M**/**P** small / full-page print (`ZPRINT`, not decoded).

### 5.5 Filter (`clen`, also Eye By Night's Clean)

In place, rows 1–190 in the outer loop and columns 1–254 in the inner loop: an ink pixel whose 8 neighbours are all paper becomes paper. The border pixels are never touched. Version 1.5 can run it automatically on each capture scan.

### 5.6 Overlay (menu O)

A one-bit image is merged into the existing master with v = 15:

- **C** capture a fresh scan at code 7
- **L** load a `.CF` SCREEN$
- **B** set the overlay brightness
- **E** erase the master

Where the overlay is **white**, the master pixel is forced to 15 (white); where it is ink, the master shows through. The pair quirk still applies. **Opaque** inverts the overlay first, so its ink areas punch white.

## 6. Video 3-D (McMichael)

![menu](docs/img/video3d-menu.png) ![modes](docs/img/video3d-modes.png)

Input: a `.CM` master loaded at **32000**. The render works at **256 × 96**, one sample per master *byte*, i.e. per vertical pixel pair. The byte is classified as:

- 0 → level 0
- {03, 30, 33} → level 1
- {07, 70, 77} → level 2
- {0B, B0, BB} → level 3
- anything else → level 4

Parameters (BASIC line 210): depth s = 1…4, effect = normal/inverted, height for level n

```
H(n) = |n − 4·invert| · (1 + 2s) + 2
```

The render (exact):

```
K = 188 − |H(0) − H(4)|;  A = 0
for Y = 0..95:                         ; back to front
    B = 191 − K + 2Y                   ; baseline screen row
    if B > 191: B = 191; A += |H(0) − H(1)|      ; flatten what would fall off the bottom
    for X = 0..255:
        L = level(master[Y + 96·X]); Z = H(L)
        if Z < A: continue
        Z −= A; top = B − Z
        clear pixel (X, top)            ; the surface itself is a gap
        set pixels (X, top+2 … B)       ; the solid column below it hides rows behind
        each touched cell's attribute = colour(L)
```

Colour (attribute = PAPER over black ink):

| Palette | Levels 0 and 4 | Levels 1, 2, 3 |
|---|---|---|
| b&w | white (56) | white (56) |
| warm | white (56) | yellow 48, magenta 24, red 16 |
| cold | white (56) | blue 8, green 32, cyan 40 |

Viewing keys:

- **I** invert
- **H** horizontal flip, of the bitmap (`hfls`) and of the attributes (`hflc`)
- **E** erase colour (`clat`)
- **S** save SCREEN$
- **M**/**P** print
- **R** review the last image (it is kept at 0xDD00)

The render takes about 2 minutes on a real 2068.

## 7. What the modern device must do

**Compatibility (so 1989 software and files keep working)**

1. **Port 0 legacy mode.** Present the exact IN/OUT protocol of §2 from a stored frame:
   - bit 0 strobes once per 2068 "line read"
   - a frame counter advances one column per vertical sync and restarts on a bit-3 pulse
   - bit 1 = (luma at column, row) > threshold(code)
   - a register sets the code→threshold order (§3), position offsets and stretch

   With this, unmodified Eye By Night and Videotex capture from a frozen NTSC frame or an SD-card image. This is the hard part, because the 2068 code times itself against the strobe rather than against a clock. The device should answer *only* when the Z80 reads, which makes it timing-tolerant: hold bit 0 high between reads, pull it low on the read that represents "the next line", and count reads per frame.
2. **Write `.CM` master files** (§5.3, with or without the pair quirk) and `.CF` SCREEN$ files, so the new captures load into the original Videotex and Video 3-D.

**Native mode (new driver software)**

3. Grab a whole field at once from an NTSC decoder (8-bit luma). A 2068 `INIR` loop pulls 6 KB in about 40 ms, so a live 1-bit viewfinder runs at around 10–15 frames per second.
4. Produce the four Videotex threshold scans (or any number) **in software from one frame**: exact, instant, no frame-to-frame drift. Auto-levels replaces the brightness ritual; a histogram (the ANLYZR idea) guides it.
5. Feature parity, all re-implemented on the Z80 (or offloaded, as an option):

   | Area | Features |
   |---|---|
   | Capture | single high-contrast; 8-level dithered (Eye By Night, period-7 patterns available as a "1987 look"); 4-scan master (Videotex) |
   | Display | 13-step greyscale renderer, exact |
   | Editing | filter; invert; horizontal and vertical flip; cut & paste; overlay (transparent/opaque) |
   | Video 3-D | depth 1–4, normal/inverted, b&w/warm/cold |
   | Output | small and full-page print, SCREEN$ save |
6. Things the original could not do:
   - true 16-level (or 256-level) master files
   - 512 × 192 hi-res capture, which Michaud announced and never shipped
   - 8 × 1 hi-colour capture
   - SD-card import (JPEG/PNG) and export (PNG of any view)

## 8. Open items

- `ZPRINT.C1` (small and full-page print, 1,300 bytes) has not been decoded. Its output geometry would be needed for exact print emulation.
- Cut & paste in Eye By Night is only partly traced.
- VideoCopy (Okimate colour print) is not on the disk. A copy may exist on another archived disk.
- The `.BW` program variants have not been compared with the `.B1` versions.
- Eye By Night's sync-meter thresholds (strobe count windows 4 and 48, the 512-sample window) are read from the code but have not been run.
- The resistor-to-bit mapping on the schematic (*Sinc-Link* via *RAMTOP*, timexsinclair.com #42116) is hand-drawn and ambiguous. §3's conclusion rests on the software and the sample captures, not on the drawing.

## Sources (timexsinclair.com post IDs)

Michaud "Digital Imagizing" Parts 1–2 (#42062, #42071, #42354) and the corrected schematic (#42116); Carlson (#45036, #45039); Jeff Taylor's Videotex v1.5 review (#23574); Videotex review (#23228); Shade program review (#23683); Marty Miller's 74HCT273 fix (#23353); Robert Shade's capture notes (#65093); program disk (#72952).
