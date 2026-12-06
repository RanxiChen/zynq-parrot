#!/usr/bin/env python3
"""Preflight PolyBench with the instrumented and plain Spike/pk references."""
import argparse
from collections import Counter
from pathlib import Path
import re

from m1 import execute


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("spike", "pk", "trace-pk", "dtb", "build", "out"):
        parser.add_argument(f"--{option}", required=True, type=Path)
    args = parser.parse_args()
    allowed = {57, 63, 64, 80, 93, 169, 214}
    args.out.mkdir(parents=True, exist_ok=False)
    with (args.out / "syscalls.tsv").open("w") as report:
        report.write("kernel\tmode\tsyscalls\n")
        for kernel in ("gemm", "2mm", "atax", "lu", "cholesky", "jacobi-2d", "fdtd-2d", "correlation"):
            for mode in ("time", "dump"):
                stem = f"{kernel}-{mode}"
                elf = args.build.resolve() / f"{stem}.elf"
                directory = args.out / stem
                spike = [str(args.spike), "--isa=rv64gc", f"--dtb={args.dtb}"]
                status, _ = execute([*spike, str(args.trace_pk), str(elf)],
                                    directory / "trace", Path("/dev/null"), False)
                log = (directory / "trace/stderr.log").read_bytes()
                # Match only the instrumentation tags emitted by trace-pk.
                records = re.findall(rb"ZFASE_ENTER,([0-9a-f]+),([0-9a-f]+),", log)
                numbers = [int(number, 16) for _, number in records]
                counts = dict(sorted(Counter(numbers).items()))
                report.write(f"{kernel}\t{mode}\t{counts}\n")
                report.flush()
                print(f"{kernel} {mode} {counts}", flush=True)
                if unknown := counts.keys() - allowed:
                    raise SystemExit(f"{stem}: out-of-scope syscalls {sorted(unknown)}")
                assert status == 0 and numbers and numbers[-1] == 93
                status, stdout = execute([*spike, str(args.pk), str(elf)],
                                         directory / "plain", Path("/dev/null"), False)
                assert status == 0
                if mode == "time":
                    assert counts.get(169) == 2 and float(stdout.strip()) >= 0, stem
                else:
                    # pk routes the target console (including fd 2) to Spike stdout.
                    dump = stdout
                    (directory / "plain/dump.bin").write_bytes(dump)
                    assert dump.startswith(b"==BEGIN DUMP_ARRAYS==\n") and (
                        b"==END   DUMP_ARRAYS==\n" in dump), stem


if __name__ == "__main__":
    main()
