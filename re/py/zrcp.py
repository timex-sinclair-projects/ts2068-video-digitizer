"""Minimal client for the ZEsarUX remote control protocol (ZRCP)."""
import os, socket

EMU = os.environ.get("ZESARUX", "/Applications/zesarux.app/Contents/MacOS/zesarux")

class Z:
    def __init__(self, port=10000):
        self.s = socket.create_connection(("127.0.0.1", port), timeout=10)
        self.read_prompt()

    def read_prompt(self):
        buf = b""
        while not buf.rstrip().endswith(b"command>"):
            chunk = self.s.recv(65536)
            if not chunk: break
            buf += chunk
        return buf.decode("latin1")

    def cmd(self, c):
        self.s.sendall((c + "\n").encode())
        return self.read_prompt().replace("command>", "").strip()
