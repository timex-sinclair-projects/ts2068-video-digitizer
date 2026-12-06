# TS2068 Video Digitizer

A modern video digitizer for the Timex/Sinclair 2068: grab a whole frame from an NTSC camera (or load an image from SD card) instead of the one-column-per-frame capture of the 1987 board, while keeping every processing feature of the original software and staying compatible with it.

The original hardware was Eric Michaud's digitizer (Toronto T/S Users Club, *Sinc-Link* 1987), later produced as a PCB by SMUG. Its software was Michaud's **Eye By Night**, followed by John McMichael's **Videotex** and **Video 3-D** (1989).

## Status

Phase 1, understanding the original, is done:

- [SPEC.md](SPEC.md) documents the port-0 hardware protocol, the Videotex master-file format, every greyscale setting, the filter, the overlay, the Video 3-D renderer, and the "inverted levels" disagreement between Eye By Night and Videotex.
- [`re/`](re/) holds the disassembly, reference models in Python (`videotex.py`, `video3d.py`), and scripts that run the original machine code in ZEsarUX to check the models. The models match the original pixel for pixel.

Phase 2, the hardware design, has a first draft: [HARDWARE.md](HARDWARE.md). It's an expansion-bus card with an RP2350B and a TVP5150AM1 NTSC decoder, composite, S-Video and loop-through jacks, microSD plus a USB drive, 8 MB PSRAM and a capture button. It has two modes: a virtual 1987 board on port 0, and fast native ports. The legacy port is modelled in ZEsarUX ([zesarux-tspico](https://github.com/timex-sinclair-projects/zesarux-tspico), branch `digitizer-legacy`): the unmodified Videotex and Eye By Night capture from a still picture with 0 pixel differences from the models (HARDWARE.md §3). The bench prototype, a Pico 2 with a TVP5150 breakout, has its firmware and host tool ready in [bench/](bench/README.md). It is waiting for parts.

## Original software

`re/bin/` contains the programs and sample captures from the Larken disk archived at [timexsinclair.com](https://timexsinclair.com/). They remain the work of their authors (Eric Michaud, John McMichael, Robert Shade, SMUG) and are included so the analysis can be reproduced.

## License

The code and documentation in this repository are released under the [MIT License](LICENSE). This does not cover the original 1987–89 programs and sample captures in `re/bin/`, which belong to their authors.
