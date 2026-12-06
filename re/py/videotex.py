"""Reference model of John McMichael's Videotex (1989), decoded from VDTEXT.C1.

Master file (.CM): 24576 bytes, loaded at 38912 (0x9800).
  column-major: byte index = x*96 + y//2, x 0..255, y 0..191
  high nibble = pixel (x, y even), low nibble = pixel (x, y+1)
  nibble values written by capture: 0 (dark in all 4 scans), 3, 7, 11, 15 (bright in scan 4)
"""
import sys
from PIL import Image

GLEV = [  # 13 greyscale settings, slider left to right: (d, c, mode)
    (3,12,0),(1,4,7),(2,5,7),(3,6,7),(1,10,7),(2,11,7),(3,12,7),
    (4,13,7),(5,14,7),(9,12,7),(10,13,7),(11,14,7),(3,12,14)]
DEFAULT = 6  # (3,12,7): five levels -> black, 75%, 50%, 25%, white

def load_master(path):
    d = open(path, 'rb').read()
    assert len(d) == 24576
    px = [[0]*256 for _ in range(192)]
    for x in range(256):
        for yy in range(96):
            b = d[x*96+yy]
            px[2*yy][x] = b >> 4
            px[2*yy+1][x] = b & 15
    return px

def capture(levels_per_scan):
    """levels_per_scan: list of 4 bitmaps (192x256 of 1=ink/dark) for scans 1..4.
    Reproduces cnvt including the vertical-pair quirk."""
    m = [[0]*256 for _ in range(192)]
    for n, ink in enumerate(levels_per_scan, 1):
        v = 4*n - 1
        for x in range(256):
            for y in range(0, 192, 2):
                a, b = ink[y][x], ink[y+1][x]
                if a and b: continue           # both dark: keep
                m[y][x] = 0 if a else v        # mixed: dark one is zeroed (quirk)
                m[y+1][x] = 0 if b else v
    return m

def render(px, setting=DEFAULT):
    """Returns 192x256 of 1=ink, as Videotex 'pict' draws it."""
    d, c, mode = GLEV[setting]
    out = [[0]*256 for _ in range(192)]
    if mode != 7:              # plain threshold at `mode`, value == mode drawn as a checkerboard
        for y in range(192):
            for x in range(256):
                v = px[y][x]
                if v < mode: out[y][x] = 1
                elif v == mode: out[y][x] = (x + y) & 1  # e counter parity (b stays 1 here)
        return out
    s = (c - d)//3
    t1, t2, t3 = d, d+s, d+2*s
    for x in range(256):
        hp = 0xD0 if x & 1 else 0xA8           # h' pattern byte per column parity
        for y in range(192):
            v = px[y][x]
            odd = y & 1                        # l' counts pixels down the column
            if v < t1: ink = 1
            elif v >= c: ink = 0
            elif v < t2: ink = (hp >> (6 if odd else 7)) & 1   # ~75%
            elif v < t3: ink = (hp >> (4 if odd else 5)) & 1   # ~50%
            else:        ink = (hp >> (2 if odd else 3)) & 1   # ~25%
            out[y][x] = ink
    return out

def to_png(bits, path, scale=2):
    im = Image.new('L', (256, 192))
    im.putdata([0 if b else 255 for row in bits for b in row])
    im.resize((256*scale, 192*scale), Image.NEAREST).save(path)

def grey_png(px, path, scale=2):
    im = Image.new('L', (256, 192))
    im.putdata([v*17 for row in px for v in row])
    im.resize((256*scale, 192*scale), Image.NEAREST).save(path)

if __name__ == '__main__':
    for p in sys.argv[1:]:
        px = load_master(p)
        base = p.rsplit('/',1)[-1].split('.')[0]
        grey_png(px, f'out/{base}_grey.png')
        for s in (1, DEFAULT, 11):
            to_png(render(px, s), f'out/{base}_set{s+1:02d}.png')

def clean(bits):
    """Videotex filter (clen, 0xFC2B; same routine as Eye By Night CLEA): in place, y 1..190 outer, x 1..254 inner;
    an ink pixel whose 8 neighbours are all paper is removed. Edges are never touched."""
    for y in range(1, 191):
        for x in range(1, 255):
            if not bits[y][x]: continue
            if any(bits[y+dy][x+dx] for dy in (-1,0,1) for dx in (-1,0,1) if dy or dx): continue
            bits[y][x] = 0
    return bits
