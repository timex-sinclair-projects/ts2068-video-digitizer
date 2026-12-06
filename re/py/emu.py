"""Small ZEsarUX session helper: load blocks, call a routine, read screen memory."""
import os, sys, time, subprocess
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from zrcp import Z, EMU

class Emu:
    def __init__(self, port=10011):
        self.p = subprocess.Popen([EMU, "--noconfigfile", "--machine", "TS2068", "--enable-remoteprotocol",
            "--remoteprotocol-port", str(port), "--vo", "null", "--ao", "null"],
            cwd=os.path.dirname(EMU), stdout=subprocess.DEVNULL,
            stderr=open(os.environ.get("EMU_LOG", os.devnull), "w"))
        for _ in range(40):
            time.sleep(0.5)
            try: self.z = Z(port); break
            except OSError: pass
        time.sleep(3)
        self.z.cmd("write-memory 31000 243 24 254")    # DI; JR $ : parking loop for RET (DI so ZRCP
                                                     # does not keep catching the CPU at 0038h)
    def load(self, path, addr):
        self.z.cmd(f"load-binary {os.path.abspath(path)} {addr} {os.path.getsize(path)}")
    def poke(self, addr, *vals):
        self.z.cmd(f"write-memory {addr} " + " ".join(str(v) for v in vals))
    def peek(self, addr, n):
        return bytes.fromhex(self.z.cmd(f"read-memory {addr} {n}").replace("\n", "").strip())
    def call(self, addr, wait=2.0):
        self.poke(31990, 24, 121)                        # return address 31000
        self.z.cmd("set-register SP=31990"); self.z.cmd(f"set-register PC={addr}")
        t = time.time()
        while time.time() - t < wait * 30:
            time.sleep(wait)
            if "PC=7919" in self.z.cmd("get-registers"): return True
        return False
    def close(self):
        self.p.terminate()
