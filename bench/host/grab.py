#!/usr/bin/env python3
"""Grab one NTSC field from the bench prototype and save it.

  grab.py PORT [-n LINES] [-o NAME]      capture over USB serial (e.g. /dev/cu.usbmodem1101)
  grab.py PORT --wide [-o NAME]          capture most of each line, blanking included,
                                         and suggest the 'hs' setting
  grab.py --file NAME.raw [--bpl N]      re-process a saved raw field
  grab.py PORT --cmd "st"                send a shell command and print the reply

Writes NAME.raw (lines x bytes of 4:2:2 as sent), NAME-luma.pgm (one luma
sample per pixel, one row per line), NAME-color.png and NAME-256x192.pgm (the
field scaled to the TS-2068 screen). Capture starts at the first line after
vertical sync, so the whole field is there, blanking included. The luma PGM
loads straight into the ZEsarUX virtual digitizer, e.g.
  DIGITIZER_IMAGE=NAME-luma.pgm DIGITIZER_TOP=0 DIGITIZER_LINES=262
"""
import argparse, sys, time

BPL = 1440

def read_field(port, lines, wide):
    import serial
    s = serial.Serial(port, 115200, timeout=3)
    s.reset_input_buffer()
    s.write(("cap" + (" wide" if wide else "") + (f" {lines}" if lines else "") + "\n").encode())
    while True:
        hdr = s.readline()
        if not hdr: raise SystemExit("no reply from the board")
        if hdr.startswith(b"FIELD"): break
    _, n, bpl, fid, got, skip = hdr.split()
    n, bpl, got, skip = int(n), int(bpl), int(got), int(skip)
    data = s.read(n * bpl)
    if len(data) != n * bpl: raise SystemExit(f"short read: {len(data)} of {n*bpl}")
    s.read_until(b"END\n")
    print(f"field: {n} lines x {bpl} bytes from HS+{skip}, FID {fid.decode()}, {got} of {n*bpl} bytes captured", file=sys.stderr)
    if got < n * bpl:
        print("  incomplete: the capture timed out. Run 'probe' to check PCLK/HS/VS.", file=sys.stderr)
    return data, n, bpl, skip

def command(port, cmd):
    import serial
    s = serial.Serial(port, 115200, timeout=0.5)
    s.reset_input_buffer(); s.write((cmd + "\n").encode())
    time.sleep(0.3 if cmd != "probe" else 0.5)
    sys.stdout.write(s.read(4096).decode(errors="replace"))

def score(v):
    """How luma-like a run of bytes is: luma strays from 128 and varies, chroma of
    most scenes sits near 128 (blanking is luma 16, chroma 128)."""
    m = sum(v) / len(v)
    return sum(abs(x - 128) for x in v) / len(v) + (sum((x - m) ** 2 for x in v) / len(v)) ** 0.5

def split(data, n, bpl):
    """Find which byte phase is luma, line by line: HS is counted in pixel clocks,
    so a line that slips one clock swaps luma and chroma."""
    rows = [data[r * bpl:(r + 1) * bpl] for r in range(n)]
    whole = 1 if score(data[1::2][:200000]) >= score(data[0::2][:200000]) else 0
    phase, flips = [], 0
    for row in rows:
        a, b = score(row[0::2]), score(row[1::2])
        p = whole if abs(a - b) < 4 else (1 if b > a else 0)
        flips += p != whole
        phase.append(p)
    print(f"luma on {'odd' if whole else 'even'} bytes; {flips} of {n} lines slipped a clock", file=sys.stderr)
    Y = [row[p::2] for row, p in zip(rows, phase)]
    U = [row[1 - p::4] for row, p in zip(rows, phase)]       # chroma bytes: Cb, Cr alternate
    V = [row[3 - p::4] for row, p in zip(rows, phase)]
    w = min(len(r) for r in Y); cw = min(len(r) for r in V)
    return [r[:w] for r in Y], [r[:cw] for r in U], [r[:cw] for r in V], whole

def suggest_hs(data, n, bpl, skip, yoff):
    """In a wide capture, find where active video starts: blanking bytes are
    the same on every line, picture bytes are not."""
    rows = [data[r * bpl:(r + 1) * bpl] for r in range(n)]
    live = [max(r[c] for r in rows) - min(r[c] for r in rows) > 6 for c in range(bpl)]
    if not any(live):
        print("no picture found: every column is flat. Is the camera connected?", file=sys.stderr); return
    first = live.index(True); last = bpl - 1 - live[::-1].index(True)
    start = first - 1 if first % 2 == yoff and first > 0 else first   # active video starts on a Cb byte
    print(f"picture in bytes {first}..{last} of the wide line ({last - first + 1} bytes; 1440 expected)", file=sys.stderr)
    print(f"suggested setting:  hs {skip + start}   (then plain 'cap')", file=sys.stderr)

def save(data, n, bpl, name, skip=None):
    open(name + ".raw", "wb").write(data)
    Y, U, V, yoff = split(data, n, bpl)
    if skip is not None and bpl != 1440: suggest_hs(data, n, bpl, skip, yoff)
    w = len(Y[0])
    open(name + "-luma.pgm", "wb").write(b"P5\n%d %d\n255\n" % (w, n) + b"".join(Y))
    from PIL import Image
    yimg = Image.frombytes("L", (w, n), b"".join(Y))
    u = Image.frombytes("L", (len(U[0]), n), b"".join(bytes(r) for r in U)).resize((w, n))
    v = Image.frombytes("L", (len(V[0]), n), b"".join(bytes(r) for r in V)).resize((w, n))
    Image.merge("YCbCr", (yimg, u, v)).convert("RGB").resize((w, n * 2)).save(name + "-color.png")
    # The field includes vertical blanking: scale only the lines with picture in them
    live = [i for i, r in enumerate(Y) if max(r) - min(r) > 6]
    top, bot = (live[0], live[-1] + 1) if live else (0, n)
    yimg.crop((0, top, w, bot)).resize((256, 192)).save(name + "-256x192.pgm")
    print(f"picture on captured lines {top}..{bot - 1}; the lines above are vertical blanking", file=sys.stderr)
    lo, hi = min(min(r) for r in Y), max(max(r) for r in Y)
    print(f"wrote {name}.raw, {name}-luma.pgm ({w}x{n}), {name}-color.png, {name}-256x192.pgm; luma {lo}..{hi}", file=sys.stderr)

ap = argparse.ArgumentParser()
ap.add_argument("port", nargs="?")
ap.add_argument("-n", "--lines", type=int, help="lines to capture (default: as many as fit)")
ap.add_argument("-o", "--out", default="field")
ap.add_argument("--wide", action="store_true", help="capture 1584 bytes a line from HS+120 to find the 'hs' setting")
ap.add_argument("--file")
ap.add_argument("--bpl", type=int, default=BPL, help="bytes per line of a --file (1584 for a wide capture)")
ap.add_argument("--skip", type=int, help="with --file: the HS skip it was captured with, to suggest 'hs'")
ap.add_argument("--cmd")
a = ap.parse_args()
if a.cmd:
    command(a.port, a.cmd)
elif a.file:
    d = open(a.file, "rb").read()
    save(d, len(d) // a.bpl, a.bpl, a.out, a.skip)
elif a.port:
    d, n, bpl, skip = read_field(a.port, a.lines, a.wide)
    save(d, n, bpl, a.out, skip)
else:
    ap.print_help()
