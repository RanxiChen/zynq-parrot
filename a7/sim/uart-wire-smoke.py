#!/usr/bin/env python3
"""Verify full-period UART pins, FIFO and injected memory roundtrip on a private PTY."""
from pathlib import Path
import os
import select
import shutil
import subprocess
import sys
import time


def exchange(fd, command, size=1):
    if os.write(fd, command) != len(command):
        raise AssertionError("partial simulated UART write")
    until = time.monotonic() + 240
    reply = bytearray()
    while len(reply) < size:
        timeout = max(0, until - time.monotonic())
        if not select.select([fd], [], [], timeout)[0]:
            raise TimeoutError(f"op {command[0]:#x}, received {len(reply)} of {size} bytes")
        reply.extend(os.read(fd, size - len(reply)))
    assert reply[0] == command[0], bytes(reply[:8])
    return reply[1:]


workspace, simulator, evidence = map(lambda p: Path(p).resolve(), sys.argv[1:])
evidence.mkdir()
rom = Path("src/main/resources/fase_ctrl_microcode.hex")
(evidence / rom.parent).mkdir(parents=True)
shutil.copy2(workspace / "ctrl-v1" / rom, evidence / rom)
pty = evidence / "pty"
with (evidence / "rtl.log").open("wb") as log:
    process = subprocess.Popen([simulator, "--pty-file", pty], cwd=evidence,
                               stdout=log, stderr=subprocess.STDOUT,
                               env=os.environ | {"A7_UART_BIT_CYCLES": "108"})
    try:
        until = time.monotonic() + 30
        while not pty.exists() and process.poll() is None and time.monotonic() < until:
            time.sleep(0.02)
        with (Path(pty.read_text().strip())).open("r+b", buffering=0) as serial:
            fd = serial.fileno()
            assert int.from_bytes(exchange(fd, bytes([16]), 9), "little") > 0
            exchange(fd, bytes([1, 0]))
            # Last segment in this page, data spans all 256 byte values.
            ppn = (0x80010000 >> 12).to_bytes(5, "little")
            offset = 7 << 5
            data = bytes((x * 17 + 3) % 256 for x in range(512))
            exchange(fd, bytes([20, 0]) + ppn)
            exchange(fd, bytes([offset | 14, 0]) + ppn + data)
            assert exchange(fd, bytes([offset | 12, 0]) + ppn, 513) == data
            assert exchange(fd, bytes([12, 0]) + ppn, 513) == bytes(512)
    finally:
        process.terminate()
        assert process.wait(timeout=10) == 0, process.returncode
print("PASS UART CLK, HALT, PGZERO, PGWT and PGRD over 108 clocks/bit", flush=True)
