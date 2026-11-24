#!/usr/bin/env python3
"""Verify an A7 package or run its selected link on an already configured KCU105."""
import argparse
import hashlib
import json
from pathlib import Path
import subprocess

ROOT = Path(__file__).resolve().parent
CASES = ("demo", "read_input", "coremark")


def verify_inputs():
    for line in (ROOT / "READY").read_text().splitlines():
        expected, relative = line.split(maxsplit=1)
        digest = hashlib.sha256()
        with (ROOT / relative).open("rb") as source:
            for block in iter(lambda: source.read(1024 * 1024), b""):
                digest.update(block)
        if digest.hexdigest() != expected:
            raise RuntimeError(f"input hash mismatch: {relative}")


def select_runtime(names, required_flag=b""):
    for name in names:
        runtime = ROOT / name
        if not runtime.is_file():
            continue
        try:
            probe = subprocess.run([str(runtime), "--help"], check=False, timeout=5,
                                   stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
        except (OSError, subprocess.TimeoutExpired):
            continue
        if probe.returncode in (0, 2) and b"Usage: zfase " in probe.stdout and required_flag in probe.stdout:
            return runtime
    raise RuntimeError(f"packaged runtime failed to start: {names}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    link = parser.add_mutually_exclusive_group(required=True)
    link.add_argument("--pcie", metavar="BAR")
    link.add_argument("--uart")
    link.add_argument("--verify-package", action="store_true")
    parser.add_argument("--case", choices=CASES)
    parser.add_argument("--evidence", type=Path)
    args = parser.parse_args()
    verify_inputs()
    runtime = select_runtime(("zfase",), required_flag=b"--no-dma-pages")
    if args.verify_package:
        print(f"PASS package SHA-256 and runtime startup ({runtime.name})")
        return
    if args.evidence is None:
        parser.error("--evidence is required when running hardware")
    profile = "pcie" if args.pcie else "uart"
    if not (ROOT / f"images/a7-{profile}.bit").is_file():
        parser.error(f"the package does not contain the {profile} image")
    if args.uart and args.case is None:
        parser.error("select one --case for UART after each external SoC reset")
    destination = args.evidence.resolve()
    if destination == ROOT or ROOT in destination.parents:
        parser.error("write runtime evidence to a directory outside the read-only package")
    from validate import compare

    for case in (args.case,) if args.case else CASES:
        reference = ROOT / "reference" / case
        out = args.evidence.resolve() / case
        out.mkdir(parents=True, exist_ok=False)
        if args.pcie:
            reset = subprocess.run([str(ROOT / "pcie-reset"), args.pcie],
                                   check=True, text=True, stdout=subprocess.PIPE, timeout=20)
            (out / "bar-status.txt").write_text(reset.stdout)
        source_command = json.loads((reference / "plain/command.json").read_text())
        index = next(i for i, value in enumerate(source_command) if value.endswith(".elf"))
        elf = ROOT / "elf" / Path(source_command[index]).name
        command = [str(runtime), "--hz", "50000000", "--csv", str(out / "events.csv"),
                   "--timeout-ms", "30000"]
        if args.pcie:
            command += ["--pcie", args.pcie, "-", "-", "--no-dma-pages"]
        else:
            command += ["--uart", args.uart]
        command += [str(elf), *source_command[index+1:]]
        (out / "command.json").write_text(json.dumps(command, indent=2) + "\n")
        stdin = ROOT / "reference" / ("input.bin" if case == "read_input" else "empty.bin")
        with stdin.open("rb") as src, (out / "stdout.bin").open("wb") as stdout, \
                (out / "host.log").open("wb") as stderr:
            result = subprocess.run(command, stdin=src, stdout=stdout, stderr=stderr,
                                    timeout=180, check=False)
        (out / "exit-status").write_text(f"{result.returncode}\n")
        expected_status = int((reference / "plain/exit-status").read_text())
        if result.returncode != expected_status:
            raise RuntimeError(f"{case}: exit {result.returncode}, expected {expected_status}")
        summary = compare(case, out, reference)
        if args.pcie:
            operations = (out / "events.csv").read_text()
            if "XDMA_" in operations or "PGWT" not in operations or "PGZERO" not in operations:
                raise RuntimeError(f"{case}: expected page commands over BAR with DMA disabled")
        summary["exit"] = result.returncode
        (out / "result.json").write_text(json.dumps(summary, indent=2) + "\n")
        print(f"PASS {case}: {summary}", flush=True)


if __name__ == "__main__":
    main()
