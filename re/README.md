# Reverse-engineering kit

- `bin/` raw blocks pulled from the Larken digitizer disk TAPs (programs, menu screens, JEFF01-03 sample masters, synthetic test masters T_*)
- `asm/` z80dasm output (vdtext_code.asm starts after the 384-byte row table)
- `py/videotex.py`, `py/video3d.py` verified reference models (see ../SPEC.md)
- `py/emu.py`, `py/run3d.py`, `py/check_glev.py` drive headless ZEsarUX (TS2068) through its remote protocol to run the original code and read screen memory back
- `py/legacy_scan.py` and `py/legacy_check.py` run the original scan routines against the virtual digitizer in the zesarux-tspico fork (set `ZESARUX` to its binary) and check every pixel; evidence goes to `out/legacy/`
- `out/` renders and emulator screen dumps

Re-check all 13 Videotex settings:  for s in $(seq 0 12); do python3 py/check_glev.py $s & done; wait
Video 3-D against the emulator:      T=200 python3 py/run3d.py bin/JEFF02.CM.bin 2 0 cold out/x.png   (then compare out/x.scr with video3d.render)
Source: the Larken digitizer program disk and sample-capture disk archived at timexsinclair.com (computer_media #72952).
