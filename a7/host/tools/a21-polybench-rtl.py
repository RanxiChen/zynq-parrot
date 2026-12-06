#!/usr/bin/env python3
"""Run the same PolyBench ELF in RTL and compare its dump with Spike/pk."""
import argparse
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import runpy

from types import SimpleNamespace


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    for option in ("runtime", "sim", "build", "reference", "out"):
        parser.add_argument(f"--{option}", required=True, type=Path)
    parser.add_argument("--no-dma-pages", action="store_true")
    parser.add_argument("--jobs", type=int, default=1)
    parser.add_argument("--timeout", type=int, default=3600)
    parser.add_argument("kernels", nargs="+")
    args = parser.parse_args()
    host_options = ["--no-dma-pages"] if args.no_dma_pages else []
    info = SimpleNamespace(runtime=args.runtime.resolve(), sim=args.sim.resolve(),
                           out=args.out.resolve(), host_option=host_options, timeout=args.timeout)
    info.out.mkdir(parents=True, exist_ok=False)
    run_case = runpy.run_path(str(Path(__file__).with_name("vm-regression.py")))["run_case"]

    def validate(job):
        kernel, mode = job
        name = f"{kernel}-{mode}"
        elf = args.build.resolve() / f"{name}.elf"
        row = run_case(info, name, elf, ["--vm-trap-csrs"], (0,))
        output = info.out / name
        if row["result"] == "pass":
            if mode == "dump":
                expected = (args.reference / name / "plain/dump.bin").read_bytes()
                actual = (output / "host.log").read_bytes()
                if actual != expected or (output / "stdout.log").stat().st_size:
                    row["result"] = "dump mismatch"
            else:
                try:
                    assert float((output / "stdout.log").read_bytes().strip()) >= 0
                except (AssertionError, ValueError):
                    row["result"] = "missing or invalid timing output"
        (output / "result.json").write_text(json.dumps(row) + "\n")
        print(json.dumps(row), flush=True)
        return row["result"] == "pass"

    jobs = [(kernel, mode) for kernel in args.kernels for mode in ("time", "dump")]
    with ThreadPoolExecutor(max_workers=args.jobs) as pool:
        results = list(pool.map(validate, jobs))
    return not all(results)


if __name__ == "__main__":
    raise SystemExit(main())
