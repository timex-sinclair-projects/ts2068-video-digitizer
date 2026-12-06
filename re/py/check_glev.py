import sys, os; sys.path.insert(0, os.path.dirname(__file__))
from emu import Emu
import videotex as VT, video3d as V3
s = int(sys.argv[1]); port = 10020 + s
e = Emu(port)
try:
    e.load('bin/VDTEXT.C1.bin', 63488); e.load('bin/JEFF01.CM.bin', 38912)
    d, c, mode = VT.GLEV[s]
    e.poke(64187, d); e.poke(64189, c); e.poke(64261, mode)
    ok = e.call(0xfab5, 0.5)
    got = V3.scr_bits(e.peek(16384, 6144)); want = VT.render(VT.load_master('bin/JEFF01.CM.bin'), s)
    print('setting', s, VT.GLEV[s], 'returned', ok, 'diffs', sum(got[y][x] != want[y][x] for y in range(192) for x in range(256)), flush=True)
finally:
    e.close()
