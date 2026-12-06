#!/usr/bin/env python3
"""Run fixed inputs on Alan with plain and syscall-instrumented pk."""
import argparse
from collections import defaultdict
import csv
import errno
import json
import os
from pathlib import Path
import pty
import select
import subprocess
import time
import tty


def execute(command, directory, input_path, terminal):
    directory.mkdir(parents=True, exist_ok=True)
    (directory / "command.json").write_text(json.dumps(command, indent=2) + "\n")
    with input_path.open("rb") as stdin, (directory / "stderr.log").open("wb") as stderr:
        if terminal:
            master, slave = pty.openpty()
            tty.setraw(slave)
            with (directory / "stdout.bin").open("wb") as output:
                process = subprocess.Popen(command, stdin=stdin, stdout=slave, stderr=stderr)
                os.close(slave)
                deadline = time.monotonic() + 120
                try:
                    while True:
                        timeout = max(0, deadline - time.monotonic())
                        if not select.select([master], [], [], timeout)[0]:
                            raise subprocess.TimeoutExpired(command, 120)
                        try:
                            chunk = os.read(master, 4096)
                        except OSError as error:
                            if error.errno == errno.EIO:
                                break
                            raise
                        if not chunk:
                            break
                        output.write(chunk)
                    status = process.wait(timeout=5)
                finally:
                    os.close(master)
                    if process.poll() is None:
                        process.kill()
                        process.wait()
        else:
            with (directory / "stdout.bin").open("wb") as stdout:
                status = subprocess.run(command, stdin=stdin, stdout=stdout,
                                        stderr=stderr, timeout=120).returncode
    (directory / "exit-status").write_text(f"{status}\n")
    return status, (directory / "stdout.bin").read_bytes()


def trace(directory):
    rows = []
    pending = None
    log = (directory / "stderr.log").read_text(errors="replace")
    for line in log.splitlines():
        if line.startswith("ZFASE_ENTER,"):
            if pending is not None:
                raise ValueError(f"{directory}: nested trace")
            pending = tuple(int(value, 16) for value in line.split(",")[1:])
            if pending[1] in (93, 94):
                rows.append((*pending, None))
                pending = None
        elif line.startswith("ZFASE_RETURN,"):
            if pending is None:
                raise ValueError(f"{directory}: return without entry")
            result = int(line.split(",")[1], 16)
            result -= (1 << 64) if result >= (1 << 63) else 0
            rows.append((*pending, result))
            pending = None
    if pending is not None or not rows or rows[-1][1] not in (93, 94):
        raise ValueError(f"{directory}: incomplete syscall trace")
    with (directory / "syscalls.csv").open("w", newline="") as output:
        writer = csv.writer(output)
        writer.writerow(("pc", "nr", "a0", "a1", "a2", "a3", "a4", "a5", "result"))
        writer.writerows(rows)
    return rows


def stable_coremark_output(output):
    variable = (b"Total ticks", b"Total time", b"Iterations/Sec", b"CoreMark 1.0", b"ERROR! Must execute")
    return [line for line in output.splitlines() if not line.startswith(variable)]


def stable_scored_coremark_output(output):
    # Spike may finish before CoreMark's ten-second reporting threshold.
    reporting = (b"Correct operation validated.", b"Errors detected")
    return [line for line in stable_coremark_output(output) if not line.startswith(reporting)]


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--spike", required=True)
    parser.add_argument("--pk", required=True)
    parser.add_argument("--trace-pk", required=True)
    parser.add_argument("--dtb", type=Path, required=True)
    parser.add_argument("--build", type=Path, default=Path("build/target"))
    parser.add_argument("--evidence", type=Path, required=True)
    parser.add_argument("--iterations", type=int, default=2000)
    parser.add_argument("--page-roundtrip-only", action="store_true")
    args = parser.parse_args()
    if args.iterations <= 0:
        parser.error("--iterations must be positive")
    args.evidence.mkdir(parents=True, exist_ok=True)
    data = bytes((29 * i + 17) % 256 for i in range(5000))
    hash_value = 2166136261
    for value in data:
        hash_value = ((hash_value ^ value) * 16777619) & 0xffffffff
    (args.evidence / "input.bin").write_bytes(data)
    (args.evidence / "empty.bin").write_bytes(b"")

    demo_output = b"ZFASE_BEGIN\n" + bytes(65 + i % 26 for i in range(640)) + b"\nZFASE_RESUMED\n"
    read_output = f"bytes={len(data)} fnv1a={hash_value:08x} short=1 eof=1\n".encode()
    buffer_output = b"S_IFCHR\nalpha beta\ngamma delta\n"
    cases = [
        ("demo", "demo", ["run", "zfase"], "empty", False, 37, demo_output),
        ("coremark", "coremark", ["0", "0", "0x66", str(args.iterations)], "empty", True, 0, None),
        ("read_input", "read_input", [], "input", True, 0, read_output),
    ]
    cases.extend((f"buffer-{mode}", "demo", ["buffer", mode], "empty", True, 0, buffer_output)
                 for mode in ("default", "line", "full", "none"))

    if args.page_roundtrip_only:
        expected_page = bytes(value ^ ((7 * i + 3) % 256) for i, value in enumerate(data[:4096]))
        cases = [("page_roundtrip", "page_roundtrip", [], "input", True, 0, expected_page)]

    summary = []
    for name, elf, argv, stdin, terminal, expected_status, expected in cases:
        results = []
        for mode, pk in (("plain", args.pk), ("trace", args.trace_pk)):
            directory = args.evidence / name / mode
            command = [args.spike, "--isa=rv64gc", f"--dtb={args.dtb}", pk,
                       str(args.build / f"{elf}.elf"), *argv]
            status, output = execute(command, directory, args.evidence / f"{stdin}.bin", terminal)
            if status != expected_status or (expected is not None and output != expected):
                raise RuntimeError(f"{name}/{mode}: unexpected exit {status} or output {output!r}")
            if name == "coremark":
                crcs = [b"0xe9f5", b"0xe714", b"0x1fd7", b"0x8e3a", b"[0]crcfinal"]
                if args.iterations == 2000:
                    crcs.append(b"0x4983")
                for crc in crcs:
                    if crc not in output:
                        raise RuntimeError(f"{name}/{mode}: expected CRC missing: {crc!r}")
                output = stable_coremark_output(output)
            results.append(output)
        if results[0] != results[1]:
            raise RuntimeError(f"{name}: pk instrumentation changed stable output")
        rows = trace(args.evidence / name / "trace")
        totals = defaultdict(lambda: [0, 0, 0])
        for _, nr, _, _, count, _, _, _, result in rows:
            values = totals[nr]
            values[0] += 1
            if nr in (63, 64):
                values[1] += count
                values[2] += max(0, result)
        for nr, values in sorted(totals.items()):
            summary.append((name, nr, *values))
        print(f"{name}: exit {expected_status}, {len(rows)} syscalls", flush=True)

    with (args.evidence / "syscall-summary.csv").open("w", newline="") as output:
        writer = csv.writer(output)
        writer.writerow(("case", "nr", "count", "requested_io_bytes", "returned_io_bytes"))
        writer.writerows(summary)


if __name__ == "__main__":
    main()
