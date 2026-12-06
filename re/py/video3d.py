"""Reference model of John McMichael's Video 3-D (1989), decoded from VIDO3D.C1 and checked
pixel-for-pixel against the original code running in ZEsarUX."""
import sys

def heights(depth, invert):
    # BASIC line 210: h(n) = |n - 4*invert| * (1 + 2*depth) + 2, n = level 0..4, depth 1..4
    return [abs(n - 4*invert) * (1 + 2*depth) + 2 for n in range(5)]

COLOURS = {None: (56, 56, 56), 'warm': (48, 24, 16), 'cold': (8, 32, 40)}  # PAPER attr for levels 1..3 (BASIC line 230)

def level(byte):
    for i, v in enumerate((3, 7, 11), 1):
        if byte in (v, v << 4, v * 17): return i
    return 0 if byte == 0 else 4

def render(master, depth=1, invert=0, colour=None):
    """master: 24576 bytes (.CM). Returns (bits[192][256], attrs[24][32])."""
    H = heights(depth, invert); C = COLOURS[colour]
    bits = [[0]*256 for _ in range(192)]
    attrs = [[56]*32 for _ in range(24)]
    K = 188 - abs(H[0] - H[4]); A = 0
    for Y in range(96):
        B = 191 - K + 2*Y
        if B > 191:
            B = 191; A += abs(H[0] - H[1])
        for X in range(256):
            L = level(master[Y + X*96])
            Z = H[L]
            if Z < A: continue
            Z -= A
            top = B - Z
            col = 56 if L in (0, 4) else C[L-1]
            bits[top][X] = 0                      # surface pixel is cleared ...
            attrs[top >> 3][X >> 3] = col
            for v in range(top + 2, B + 1):       # ... and the column below it is filled
                bits[v][X] = 1
                attrs[v >> 3][X >> 3] = col
    return bits, attrs

def scr_bits(scr):
    out = [[0]*256 for _ in range(192)]
    for y in range(192):
        a = ((y & 0xC0) << 5) | ((y & 7) << 8) | ((y & 0x38) << 2)
        for x in range(256):
            out[y][x] = (scr[a + (x >> 3)] >> (7 - (x & 7))) & 1
    return out
