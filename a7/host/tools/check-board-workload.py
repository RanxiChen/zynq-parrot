#!/usr/bin/env python3
"""Check output and syscall sequence against the matching Spike+pk reference."""
import csv
from pathlib import Path
import sys

from m1 import stable_coremark_output, stable_scored_coremark_output

name, expected, observed = sys.argv[1:]
expected, observed = Path(expected), Path(observed)
reference = (expected / "plain/stdout.bin").read_bytes()
actual = (observed / "stdout.bin").read_bytes()
long_coremark = name in ("coremark-2000", "coremark-long")
if long_coremark:
    assert stable_scored_coremark_output(actual) == stable_scored_coremark_output(reference), actual
    assert b"Correct operation validated." in actual, actual
elif name == "coremark":
    assert stable_coremark_output(actual) == stable_coremark_output(reference), actual
else:
    assert actual == reference, actual

with (expected / "trace/syscalls.csv").open() as source:
    want = [row["nr"] for row in csv.DictReader(source)]
with (observed / "events.csv").open() as source:
    got = list(csv.DictReader(source))
assert got and got[0]["kind"] == "boot"
assert all(row["kind"] == "syscall" for row in got[1:])
ids = [row["id"] for row in got[1:]]
if long_coremark:
    assert [nr for nr in ids if nr != "64"] == [nr for nr in want if nr != "64"]
    assert all(int(row["result"]) >= 0 for row in got[1:] if row["id"] == "64")
    cycles = [int(row["target_cycles"]) for row in got if row["id"] == "169"]
    ticks = int(next(line for line in actual.splitlines()
                     if line.startswith(b"Total ticks")).split(b":", 1)[1])
    assert len(cycles) == 2 and ticks == cycles[1] // 50 - cycles[0] // 50 > 0
else:
    assert ids == want
