#!/usr/bin/env python3
"""Grab one NTSC field from the bench prototype and save it.

  grab.py PORT [-n LINES] [-o NAME]      capture over USB serial (e.g. /dev/cu.usbmodem1101)
  grab.py --file NAME.raw [-o NAME]      re-process a saved raw field
  grab.py PORT --cmd "st"                send a shell command and print the reply

Writes NAME.raw (lines x 1440 bytes of 4:2:2 as sent), NAME-luma.pgm (720 wide,
one row per line), NAME-color.png and NAME-256x192.pgm (the field scaled to
the TS-2068 screen). The luma PGM loads straight into the ZEsarUX virtual
digitizer, e.g.  DIGITIZER_IMAGE=NAME-luma.pgm DIGITIZER_TOP=21 DIGITIZER_LINES=244
"""
import argparse, sys, time

BPL = 1440

def read_field(port, lines):
    import serial
    s = serial.Serial(port, 115200, timeout=3)
    s.reset_input_buffer()
    s.write(f"cap {lines}\n".encode())
    while True:
        hdr = s.readline()
        if not hdr: raise SystemExit("no reply from the board")
        if hdr.startswith(b"FIELD"): break
    _, n, bpl, fid, got = hdr.split()
    n, bpl, got = int(n), int(bpl), int(got)
    data = s.read(n * bpl)
    if len(data) != n * bpl: raise SystemExit(f"short read: {len(data)} of {n*bpl}")
    s.read_until(b"END\n")
    print(f"field: {n} lines, FID {fid.decode()}, {got} of {n*bpl} bytes captured", file=sys.stderr)
    if got < n * bpl:
        print("  incomplete: the capture timed out. Run 'probe' to check PCLK/AVID/VSYNC.", file=sys.stderr)
    return data, n

def command(port, cmd):
    import serial
    s = serial.Serial(port, 115200, timeout=0.5)
    s.reset_input_buffer(); s.write((cmd + "\n").encode())
    time.sleep(0.3 if cmd != "probe" else 0.5)
    sys.stdout.write(s.read(4096).decode(errors="replace"))

def split(data, n):
    """Find which byte phase is luma: luma varies, chroma of a grey scene sits near 128."""
    def spread(off):
        v = data[off::2][:200000]
        m = sum(v) / len(v)
        return sum((x - m) ** 2 for x in v) / len(v)
    yoff = 1 if spread(1) >= spread(0) else 0
    print(f"luma on {'odd' if yoff else 'even'} bytes (variance {spread(yoff):.0f} vs {spread(1-yoff):.0f})", file=sys.stderr)
    Y = [data[r * BPL + yoff: (r + 1) * BPL: 2] for r in range(n)]
    coff = 1 - yoff        # chroma bytes: Cb, Cr alternate
    U = [data[r * BPL + coff: (r + 1) * BPL: 4] for r in range(n)]
    V = [data[r * BPL + coff + 2: (r + 1) * BPL: 4] for r in range(n)]
    return Y, U, V

def save(data, n, name):
    open(name + ".raw", "wb").write(data)
    Y, U, V = split(data, n)
    w = len(Y[0])
    open(name + "-luma.pgm", "wb").write(b"P5\n%d %d\n255\n" % (w, n) + b"".join(Y))
    from PIL import Image
    yimg = Image.frombytes("L", (w, n), b"".join(Y))
    u = Image.frombytes("L", (len(U[0]), n), b"".join(bytes(r) for r in U)).resize((w, n))
    v = Image.frombytes("L", (len(V[0]), n), b"".join(bytes(r) for r in V)).resize((w, n))
    Image.merge("YCbCr", (yimg, u, v)).convert("RGB").resize((w, n * 2)).save(name + "-color.png")
    yimg.resize((256, 192)).save(name + "-256x192.pgm")
    lo, hi = min(min(r) for r in Y), max(max(r) for r in Y)
    print(f"wrote {name}.raw, {name}-luma.pgm ({w}x{n}), {name}-color.png, {name}-256x192.pgm; luma {lo}..{hi}", file=sys.stderr)

ap = argparse.ArgumentParser()
ap.add_argument("port", nargs="?")
ap.add_argument("-n", "--lines", type=int, default=244)
ap.add_argument("-o", "--out", default="field")
ap.add_argument("--file")
ap.add_argument("--cmd")
a = ap.parse_args()
if a.cmd:
    command(a.port, a.cmd)
elif a.file:
    d = open(a.file, "rb").read()
    save(d, len(d) // BPL, a.out)
elif a.port:
    d, n = read_field(a.port, a.lines)
    save(d, n, a.out)
else:
    ap.print_help()
