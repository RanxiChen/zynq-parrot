#!/usr/bin/env python3
"""Assemble A21 userspace files for the three existing PCIe bitstreams."""
import argparse
import hashlib
import json
from pathlib import Path
from shutil import copy2
import subprocess


def copy(source, target):
    target.parent.mkdir(parents=True, exist_ok=True)
    copy2(source, target)


def stack_kib(build, kernel):
    frames = []
    for mode in ("time", "dump"):
        usage = build / f"{kernel}-{mode}.elf-{kernel}.su"
        for row in usage.read_text().splitlines():
            function, size, kind = row.split("\t")
            if function.endswith(":main"):
                if kind != "static":
                    raise RuntimeError(f"dynamic stack frame: {usage}")
                frames.append(int(size))
    if len(frames) != 2:
        raise RuntimeError(f"missing main stack sizes: {kernel}")
    size = max(frames) + 64 * 1024
    kib = ((size + 4095) // 4096) * 4
    if kib > 4096:
        raise RuntimeError(f"workload exceeds Host stack allowance: {kernel}")
    return kib


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("host", "a16", "polybench-build", "polybench-reference"):
        parser.add_argument(f"--{option}", required=True, type=Path)
    parser.add_argument("out", type=Path)
    parser.add_argument("--io-inputs", type=Path)
    args = parser.parse_args()
    repo = Path(__file__).resolve().parents[1]
    out = args.out.resolve()
    out.mkdir()
    commit = subprocess.check_output(["git", "-C", repo, "rev-parse", "HEAD"])
    (out / "host-commit.txt").write_bytes(commit)
    copy(args.host, out / "bin/zfase")
    copy(args.a16 / "bin/pcie-reset", out / "bin/pcie-reset")
    copy(repo / "tools/m1.py", out / "tools/m1.py")
    for script in ("a21-board.py", "a21-fp-evidence.json", "a16-pack-results.sh"):
        copy(repo / "launch" / script, out / "launch" / script)
    cases = []
    for name, arguments in (("demo", ["run", "zfase"]), ("read_input", []),
                           ("coremark-2000", ["0", "0", "0x66", "2000"])):
        elf = f"target/{name}.elf"
        ref = f"reference/{name}"
        for file in ("input.bin", "plain/stdout.bin", "plain/exit-status"):
            copy(args.a16 / ref / file, out / ref / file)
        copy(args.a16 / elf, out / elf)
        cases.append({"name": name, "elf": elf, "args": arguments,
                      "stdin": f"{ref}/input.bin", "stdout": f"{ref}/plain/stdout.bin",
                      "exit": int((out / ref / "plain/exit-status").read_text())})

    for name in ("gemm", "2mm", "atax", "lu", "cholesky", "jacobi-2d", "fdtd-2d", "correlation"):
        elf = f"target/{name}-time.elf"
        dump_elf = f"target/{name}-dump.elf"
        dump = f"reference/{name}/dump.bin"
        time_exit = args.polybench_reference / f"{name}-time/plain/exit-status"
        dump_exit = args.polybench_reference / f"{name}-dump/plain/exit-status"
        if int(time_exit.read_text()) or int(dump_exit.read_text()):
            raise RuntimeError(f"failed Spike reference: {name}")
        for path in (elf, dump_elf):
            copy(args.polybench_build / Path(path).name, out / path)
        copy(args.polybench_reference / f"{name}-dump/plain/dump.bin", out / dump)
        cases.append({"name": name, "elf": elf, "dump_elf": dump_elf, "args": [],
                      "dump_reference": dump, "stdin": "reference/demo/input.bin",
                      "stack_kib": stack_kib(args.polybench_build, name), "exit": 0})

    copy(args.polybench_reference / "syscalls.tsv", out / "reference/polybench-syscalls.tsv")
    (out / "workloads.json").write_text(json.dumps(cases, indent=2) + "\n")
    if args.io_inputs:
        io_cases = json.loads((args.io_inputs / "io-workloads.json").read_text())
        for case in io_cases:
            paths = (case[field] for field in ("elf", "stdin", "stdout", "stderr") if field in case)
            for path in paths:
                copy(args.io_inputs / path, out / path)
        copy(args.io_inputs / "io-workloads.json", out / "io-workloads.json")
        copy(args.io_inputs / "io-provenance.json", out / "reference/io-provenance.json")
    manifest = []
    for path in sorted(out.rglob("*")):
        if path.is_file():
            with path.open("rb") as source:
                digest = hashlib.file_digest(source, "sha256").hexdigest()
            manifest.append(f"{digest}  {path.relative_to(out)}")
    (out / "SHA256SUMS").write_text("\n".join(manifest) + "\n")


if __name__ == "__main__":
    main()
