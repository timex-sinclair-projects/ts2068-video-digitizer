"""Run an unmodified 1989 scan routine against the ZEsarUX virtual digitizer (port 00h).

usage: legacy_scan.py PROGRAM PICTURE CODE PORT OUT.bin [ENV=VAL ...]
  PROGRAM  videotex  VDTEXT.C1 scan at 0xF980, threshold code at 0xF982
           capture  Videotex menu A: 4 scans at codes 4..7 merged by cnvt; writes the master
           ebn      EYE800.C1 single scan at 0x9980, threshold code at 0x9A00
           ebnscan  EYE800.C1 menu B (SCAN 0xA0A0); CODE = level-enable mask at 0x9A01
  PICTURE  DIGITIZER_IMAGE value (bars, ramp, vramp, checker or a PGM path)
Writes the 6144-byte bitmap to OUT.bin.
"""
import os, sys, time
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
HERE = os.path.dirname(os.path.abspath(__file__))
BIN = os.path.join(HERE, "..", "bin")

prog, pic, code, port, out = sys.argv[1], sys.argv[2], int(sys.argv[3]), int(sys.argv[4]), sys.argv[5]
os.environ["DIGITIZER_IMAGE"] = pic
for kv in sys.argv[6:]:
    k, v = kv.split("=", 1); os.environ[k] = v
from emu import Emu
e = Emu(port)
try:
    if prog == "videotex":                       # one scan at threshold CODE
        e.load(os.path.join(BIN, "VDTEXT.C1.bin"), 63488)
        e.poke(0xF982, code)
        ok = e.call(0xF980, 1.0)
        open(out, "wb").write(e.peek(16384, 6144))
    elif prog == "capture":                      # Videotex menu A: clear, 4 scans at 4..7, cnvt each
        e.load(os.path.join(BIN, "VDTEXT.C1.bin"), 63488)
        ok = e.call(0xFA0D, 0.5)
        for n in range(1, 5):
            v = 4 * n - 1
            e.poke(0xF982, n + 3)
            ok &= e.call(0xF980, 1.0)
            open(out + f".scan{n}", "wb").write(e.peek(16384, 6144))
            e.poke(0xFA38, v); e.poke(0xFA40, v << 4); e.poke(0xFA44, v * 17)
            ok &= e.call(0xFA20, 0.5)
        open(out, "wb").write(e.peek(38912, 24576))
    elif prog == "ebn":                          # Eye By Night: one scan (HCON's inner call)
        e.load(os.path.join(BIN, "EYE800.C1.bin"), 38912)
        e.poke(0x9A00, code)
        ok = e.call(0x9980, 1.0)
        open(out, "wb").write(e.peek(16384, 6144))
    elif prog == "ebnscan":                      # Eye By Night menu B: CODE is the level-enable mask
        e.load(os.path.join(BIN, "EYE800.C1.bin"), 38912)
        e.poke(0x9A01, code)
        ok = e.call(0xA0A0, 6.0)
        open(out, "wb").write(e.peek(16384, 6144))
    else:
        raise SystemExit("unknown program " + prog)
    print(prog, pic, code, "returned", ok, flush=True)
finally:
    e.close()
