#!/usr/bin/env python3
"""Preflight stdin/stdout workloads with Spike, then compare RTL outputs."""
import argparse
from collections import Counter
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import runpy
import subprocess
from types import SimpleNamespace

from m1 import execute, trace

ALLOWED = {57, 63, 64, 80, 93, 169, 214}


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--runtime", required=True, type=Path)
    parser.add_argument("--spike", required=True, type=Path)
    parser.add_argument("--pk", required=True, type=Path)
    parser.add_argument("--trace-pk", required=True, type=Path)
    parser.add_argument("--dtb", required=True, type=Path)
    parser.add_argument("--sim", nargs=2, action="append", metavar=("CORE", "PATH"), default=[])
    parser.add_argument("--timeout", type=int, default=3600)
    parser.add_argument("--gzip", action="store_true")
    parser.add_argument("elf", type=Path)
    parser.add_argument("stdin", type=Path)
    parser.add_argument("out", type=Path)
    opts = parser.parse_args()
    out, elf, stdin = (path.resolve() for path in (opts.out, opts.elf, opts.stdin))
    out.mkdir(parents=True)
    spike = [str(opts.spike), "--isa=rv64gc", f"--dtb={opts.dtb}"]
    status, traced = execute([*spike, str(opts.trace_pk), str(elf)], out / "trace", stdin, False)
    rows = trace(out / "trace")
    calls = Counter(row[1] for row in rows)
    (out / "syscalls.json").write_text(json.dumps(dict(sorted(calls.items()))) + "\n")
    print(elf.name, "Spike syscalls", dict(sorted(calls.items())), flush=True)
    if extra := calls.keys() - ALLOWED:
        raise SystemExit(f"STOP unsupported syscalls {sorted(extra)}")
    if status != 0:
        raise SystemExit(f"traced Spike exit {status}")
    status, expected = execute([*spike, str(opts.pk), str(elf)], out / "plain", stdin, False)
    if status != 0 or expected != traced:
        raise SystemExit("plain and instrumented Spike disagree")

    # Spike pk sends both target descriptors through one HTIF output stream.
    streams = {1: bytearray(), 2: bytearray()}
    offset = 0
    for row in rows:
        if row[1] == 64 and row[2] in streams and row[-1] > 0:
            end = offset + row[-1]
            streams[row[2]].extend(expected[offset:end])
            offset = end
    if offset != len(expected):
        raise SystemExit("Spike output length differs from successful writes")
    (out / "plain/target-stdout.bin").write_bytes(streams[1])
    (out / "plain/target-stderr.bin").write_bytes(streams[2])

    def check_gzip(path):
        if opts.gzip:
            decoded = subprocess.check_output(["gunzip", "-c", path])
            assert decoded == stdin.read_bytes(), path

    check_gzip(out / "plain/target-stdout.bin")
    run = runpy.run_path(str(Path(__file__).with_name("vm-regression.py")))["run_case"]

    def verify(job):
        core, sim, mode = job
        label = f"{core}-{mode}"
        flags = ["--no-dma-pages"] if core == "blackparrot" else []
        if mode == "paired":
            flags.append("--primitive-paired")
        info = SimpleNamespace(runtime=opts.runtime.resolve(), sim=Path(sim).resolve(), out=out,
                               host_option=flags, timeout=opts.timeout)
        row = run(info, label, elf, ["--vm-trap-csrs"], (0,), input_path=stdin)
        if row["result"] == "pass":
            observed = out / label / "stdout.log"
            if (observed.read_bytes() != streams[1] or
                    (out / label / "host.log").read_bytes() != streams[2]):
                row["result"] = "output mismatch"
            else:
                check_gzip(observed)
        (out / label / "result.json").write_text(json.dumps(row) + "\n")
        print(row, flush=True)
        return row["result"] == "pass"

    jobs = [(core, sim, mode) for core, sim in opts.sim for mode in ("normal", "paired")]
    with ThreadPoolExecutor(max_workers=6) as pool:
        results = list(pool.map(verify, jobs))
    return not all(results)


if __name__ == "__main__":
    raise SystemExit(main())
