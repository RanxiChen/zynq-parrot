#!/usr/bin/env python3
"""Check A21 count and timing evidence against historical run directories."""
import argparse
import csv
import sys
from pathlib import Path

from m1 import stable_coremark_output

# Legacy primitive ELF upload can exceed the default CSV field size.
csv.field_size_limit(sys.maxsize)


def rows(path):
    with path.open() as source:
        return list(csv.DictReader(source))


def events(run):
    return [(row["kind"], row["id"], row["pc"], row["commands"], row["round_trips"])
            for row in rows(run / "events.csv")]


def trace(path, kinds):
    records = rows(path)
    assert records[-1]["name"] == "dropped" and records[-1]["tx_bytes"] == "0", path
    assert {row["kind"] for row in records[:-1]} <= kinds, path
    assert all(row["name"] != "CLK" for row in records[:-1]), path
    return records[:-1]


def audit(run, case, expected, historic_primitive=None):
    default = run / f"{case}-default-count"
    paired = run / f"{case}-paired-count"
    assert events(default) == events(expected), f"{case}: A16 command sequence changed"
    if historic_primitive is not None:
        replay = run / f"{case}-primitive-count"
        observed = [event for event in events(replay) if event[0] == "syscall"]
        historical = [event for event in events(historic_primitive) if event[0] == "syscall"]
        assert sum(int(event[-1]) for event in observed) == sum(
            int(event[-1]) for event in historical), f"{case}: E3-4 round trips changed"

    def output(path):
        stdout = (path / "stdout.bin").read_bytes()
        return stable_coremark_output(stdout) if case == "coremark" else stdout

    for mode, count_run in (("default", default), ("paired", paired)):
        measured = run / f"{case}-{mode}-timing"
        for comparison in (count_run, measured):
            assert output(default) == output(comparison), comparison
            assert events(default) and [r[:3] for r in events(default)] == [
                r[:3] for r in events(comparison)], comparison
            assert (default / "exit-status").read_bytes() == (
                comparison / "exit-status").read_bytes(), comparison
        count = trace(count_run / "count.csv", {"command", "dma"})
        assert len(count) == sum(int(event[-1]) for event in events(count_run)), count_run
        for row in count:
            assert all(row[key] == "0" for key in ("start_ns", "sent_ns", "first_ns", "end_ns")), count_run
        trace(measured / "commands.csv", {"command", "dma"})
        services = trace(measured / "syscalls.csv", {"syscall"})
        assert len(services) == len(events(measured)) - 1, measured
        for row in services:
            stamps = [int(row[key]) for key in ("start_ns", "sent_ns", "first_ns", "end_ns")]
            assert 0 < stamps[0] and stamps == sorted(stamps), measured
        wall, = rows(measured / "wall.csv")
        assert int(wall["load_ns"]) + int(wall["run_ns"]) == int(wall["total_ns"]), measured
        assert wall["exit_status"] == (measured / "exit-status").read_text().strip(), measured
        assert wall["uclk"] == rows(measured / "events.csv")[-1]["target_cycles"], measured
    for left, right in zip(events(default), events(paired)):
        dma = lambda event: [token for token in event[3].split() if token.startswith("XDMA_")]
        assert dma(left) == dma(right), (case, left[1], "XDMA strategy differed")
    if case == "demo":
        register_run = run / "demo-paired-registers"
        assert output(default) == output(register_run), register_run
        assert (default / "exit-status").read_bytes() == (register_run / "exit-status").read_bytes()
        assert [r[:3] for r in events(default)] == [r[:3] for r in events(register_run)]



def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("results", type=Path)
    parser.add_argument("a16", type=Path, help="A16 verified-results/e53-spin-no directory")
    parser.add_argument("--e34", type=Path, help="E3-4 BOOM primitive-paired directory")
    args = parser.parse_args()
    for case in ("demo", "read_input", "coremark"):
        audit(args.results, case, args.a16 / case, args.e34 / case if args.e34 else None)
        print(f"PASS {case}", flush=True)


if __name__ == "__main__":
    main()
