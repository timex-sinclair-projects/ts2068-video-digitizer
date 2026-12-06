"""Prove the ZEsarUX virtual digitizer's timing against the unmodified 1989 programs.

Needs the fork's binary in $ZESARUX (zesarux-tspico, branch digitizer-legacy).
Writes PGM/PNG evidence to re/out/legacy/ and prints pixel differences against
the Python models: 0 everywhere means the model and the real code agree.
"""
import os, sys, subprocess
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import videotex as VT, video3d as V3
BIN = os.path.join(HERE, "..", "bin"); OUT = os.path.join(HERE, "..", "out", "legacy")
os.makedirs(OUT, exist_ok=True)
THR = [16 + 32 * c for c in range(8)]            # the emulator's ascending ladder
LUMA = {0: 0, 3: 160, 7: 192, 11: 224, 15: 250}  # master value -> brightness between ladder steps

def write_pgm(path, img):
    h, w = len(img), len(img[0])
    open(path, "wb").write(b"P5\n%d %d\n255\n" % (w, h) + bytes(v for row in img for v in row))


def run(jobs):
    """jobs: list of (prog, picture, code, out, env). Run four emulators at a time."""
    env = dict(os.environ)
    procs, port = [], 10100
    for i, (prog, pic, code, out, extra) in enumerate(jobs):
        procs.append(subprocess.Popen([sys.executable, os.path.join(HERE, "legacy_scan.py"), prog, pic,
                                       str(code), str(port + i), out] + extra, env=env))
        if len(procs) == 4:
            [p.wait() for p in procs]; procs = []
    [p.wait() for p in procs]

def bits(path): return V3.scr_bits(open(path, "rb").read())
def diffs(a, b): return sum(a[y][x] != b[y][x] for y in range(192) for x in range(256))

master = VT.load_master(os.path.join(BIN, "JEFF01.CM.bin"))
luma = [[LUMA[master[y][x]] for x in range(256)] for y in range(192)]
pic = os.path.join(OUT, "jeff01.pgm"); write_pgm(pic, luma)

def model_scan(code, dx=0, dy=0):
    """Ink where the picture is no brighter than the threshold; outside the picture is black."""
    out = []
    for y in range(192):
        yy = y + dy
        out.append([1 if not (0 <= yy < 192 and 0 <= x + dx < 256) or luma[yy][x + dx] <= THR[code] else 0
                    for x in range(256)])
    return out

jobs = [("capture", pic, 0, f"{OUT}/vt_capture.cm", []),
        ("ebn", pic, 4, f"{OUT}/ebn_code4.scr", []),
        ("ebnscan", "ramp", 255, f"{OUT}/ebnscan_ramp_asc.scr", []),
        ("ebnscan", "ramp", 255, f"{OUT}/ebnscan_ramp_desc.scr", ["DIGITIZER_LEVELS=desc"])]
run(jobs)

# 1. Videotex: each of the 4 scans, and the merged master, against the model
ok = True
for n in range(1, 5):
    d = diffs(bits(f"{OUT}/vt_capture.cm.scan{n}"), model_scan(n + 3))
    print(f"Videotex scan {n} (code {n+3}): {d} pixel differences"); ok &= d == 0
for n in (1, 4): VT.to_png(bits(f"{OUT}/vt_capture.cm.scan{n}"), f"{OUT}/vt_scan{n}.png")
VT.to_png(bits(f"{OUT}/ebn_code4.scr"), f"{OUT}/ebn_code4.png")
got = VT.load_master(f"{OUT}/vt_capture.cm")
VT.grey_png(got, f"{OUT}/vt_capture_master.png")
want = VT.capture([model_scan(n + 3) for n in (1, 2, 3, 4)])
d = sum(got[y][x] != want[y][x] for y in range(192) for x in range(256))
print(f"Videotex master vs model: {d} differences; vs JEFF01 itself: "
      f"{sum(got[y][x] != master[y][x] for y in range(192) for x in range(256))}")
ok &= d == 0

# 2. Eye By Night single scan: its framing constants (100 fields, delay 150) shift the picture
got = bits(f"{OUT}/ebn_code4.scr")
best = min(((diffs(got, model_scan(4, dx, dy)), dx, dy) for dx in range(0, 9) for dy in range(-16, 1)))
print(f"Eye By Night scan, code 4: best fit dx={best[1]} dy={best[2]} with {best[0]} differences")
ok &= best[0] == 0
EBN_DX, EBN_DY = best[1], best[2]

# 3. Eye By Night menu B, all 8 levels, on a ramp: ascending (Videotex order) vs descending ladder
eye = open(os.path.join(BIN, "EYE800.C1.bin"), "rb").read()
pat = [eye[0x930 + 8 * L: 0x930 + 8 * L + 7] for L in range(8)]
def addr(y, xb): return ((y & 0xC0) << 5) | ((y & 7) << 8) | ((y & 0x38) << 2) | xb

def model_menu_b(order):
    """Rows above the picture (EBN frames EBN_DY lines higher) and columns past it are black.
    SCAN 0xA0A0: level L (7 down to 0) is a scan at code L with L extra skipped fields,
    ANDed with that level's dither bytes (cycled every 7 screen bytes) and ORed into the buffer."""
    thr = THR if order == "asc" else THR[::-1]
    buf = [[0] * 256 for _ in range(192)]
    for L in range(7, -1, -1):
        for y in range(192):
            for x in range(256):
                xi = int((x + EBN_DX + L) * 2.8125)
                ink = 1 if xi >= 720 or y + EBN_DY < 0 or (xi * 255 // 719) <= thr[L] else 0
                p = (pat[L][addr(y, x >> 3) % 7] >> (7 - (x & 7))) & 1
                buf[y][x] |= ink & p
    return buf

for order in ("asc", "desc"):
    b = bits(f"{OUT}/ebnscan_ramp_{order}.scr")
    d = diffs(b, model_menu_b(order)); ok &= d == 0
    VT.to_png(b, f"{OUT}/ebnscan_ramp_{order}.png")
    ink = sum(map(sum, b)) / (192 * 256)
    left, right = (sum(r[x] for r in b for x in range(0, 32)) / (192 * 32),
                   sum(r[x] for r in b for x in range(224, 256)) / (192 * 32))
    print(f"Eye By Night menu B, ramp, ladder {order}: {d} differences from the model; "
          f"ink {ink:.0%} (dark end {left:.0%}, bright end {right:.0%})")
print("ALL MATCH" if ok else "MISMATCH")
