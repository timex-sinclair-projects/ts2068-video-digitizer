"""Run Video 3-D's machine code in ZEsarUX on a master file and screenshot the result."""
import sys, os, time, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from zrcp import Z, EMU
from PIL import Image
RE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
H1, C1 = 64353, 64363

def run(master, stp, eff, colour, out, port=10007):
    emu = subprocess.Popen([EMU, "--noconfigfile", "--machine", "TS2068", "--enable-remoteprotocol",
        "--remoteprotocol-port", str(port), "--vo", "null", "--ao", "null"],
        stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    try:
        for _ in range(40):
            time.sleep(0.5)
            try: z = Z(port); break
            except OSError: pass
        time.sleep(3)
        z.cmd(f"load-binary {RE}/bin/VIDO3D.C1.bin 63488 1280")
        z.cmd(f"load-binary {RE}/{master} 32000 24576")
        for n in range(5):
            h = abs(n - 4*eff) * (1 + 2*stp) + 2
            z.cmd(f"write-memory {H1+2*n} {h & 255} {h >> 8}")
        c = (56, 56, 56) if not colour else ((48, 24, 16) if colour == 'warm' else (8, 32, 40))
        for i, v in enumerate(c):
            z.cmd(f"write-memory {C1+2*i} {v} 0")
        pass
        z.cmd("write-memory 31000 24 254"); z.cmd("write-memory 31990 24 121"); z.cmd("set-register SP=31990")
        z.cmd("set-register PC=63488")
        pass
        for i in range(int(os.environ.get("T","170"))//10):
            time.sleep(10)
            if z.cmd("read-memory 64349 2").startswith("60"): break
        bmp = out[:-4] + ".bmp"
        z.cmd(f"save-screen {os.path.abspath(bmp)}"); time.sleep(0.5)
        Image.open(bmp).save(out); os.remove(bmp)
        print(out, "Y done =", z.cmd("read-memory 64349 2"))
        hexs = z.cmd("read-memory 16384 6912").replace("\n","").strip()
        open(out[:-4] + ".scr", "wb").write(bytes.fromhex(hexs))
    finally:
        emu.terminate()

if __name__ == "__main__":
    run(sys.argv[1], int(sys.argv[2]), int(sys.argv[3]), sys.argv[4] if len(sys.argv) > 4 and sys.argv[4] != '-' else None, sys.argv[5])
