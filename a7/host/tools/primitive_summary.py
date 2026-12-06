#!/usr/bin/env python3
"""Compare paired BOOM E3-4 cases and count injections from the ctrl-v1 ROM."""
import argparse
from collections import Counter
import csv
from pathlib import Path
import sys

from m1 import stable_coremark_output

csv.field_size_limit(sys.maxsize)


def rom_injections(path):
    words = [int(word, 16) for word in path.read_text().split()]
    # NulCtrlMPMicrocode: ctrl_inst64=bit 35, ctrl_last=bit 32.
    # The loop tuples hold the first and last inclusive cnt_run and trip count.
    routines = {
        "NEXT": (8, None), "MMU": (43, None), "INST": (48, None),
        "FTLB": (50, None), "SYNCI": (61, None), "REGRD": (63, None),
        "REGWT": (69, None), "REDIR": (75, None), "MEMRD": (92, None), "MEMWT": (101, None),
        "PGZERO": (110, (4, 14, 64)), "PGRD": (173, (11, 29, 8)), "PGWT": (214, (10, 29, 8)),
    }
    counts = {"HALT": 0, "CLK": 0, "UCLK": 0, "XDMA_C2H": 0, "XDMA_H2C": 0}
    for name, (start, loop) in routines.items():
        end = next(idx for idx in range(start, len(words)) if words[idx] & (1 << 32))
        count = sum((word >> 35) & 1 for word in words[start:end + 1])
        if loop:
            first, last, repeats = loop
            assert start + last <= end, (name, loop)
            count += (repeats - 1) * sum((word >> 35) & 1 for word in words[start + first:start + last + 1])
        counts[name] = count
    return counts


def read_rows(path):
    with path.open() as source:
        return list(csv.DictReader(source))


def syscall_sequence(rows):
    return [(row["id"], row["pc"]) for row in rows if row["kind"] == "syscall"]


def output_row(case, mode, row, counts):
    ops = Counter()
    for token in row["commands"].split():
        cmd, sep, count = token.partition("*")
        ops[cmd] += int(count) if sep else 1
    assert sum(ops.values()) == int(row["round_trips"]), row
    dma = ops["XDMA_C2H"] + ops["XDMA_H2C"]
    return {
        "case": case, "mode": mode, "kind": row["kind"], "nr": row["id"], "name": row["name"],
        "samples": 1, "commands": sum(ops.values()) - dma, "dma": dma,
        "injected_instructions_from_rom": sum(value * counts[cmd] for cmd, value in ops.items()),
        "explicit_inst_commands": ops["INST"], "round_trips": int(row["round_trips"]),
        "tx_bytes": int(row["tx_bytes"]), "rx_bytes": int(row["rx_bytes"]),
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--rom", type=Path, required=True)
    parser.add_argument("--default", type=Path, required=True)
    parser.add_argument("--primitive", type=Path, required=True)
    parser.add_argument("--output", type=Path, required=True)
    parser.add_argument("cases", nargs="+")
    args = parser.parse_args()
    counts = rom_injections(args.rom)
    per_event = []
    for case in args.cases:
        ordinary = args.default / case
        primitive = args.primitive / case
        left = (ordinary / "stdout.bin").read_bytes()
        right = (primitive / "stdout.bin").read_bytes()
        if case == "coremark":
            assert stable_coremark_output(left) == stable_coremark_output(right), case
        else:
            assert left == right, case
        assert (ordinary / "exit-status").read_bytes() == (primitive / "exit-status").read_bytes(), case
        a, b = (read_rows(run / "events.csv") for run in (ordinary, primitive))
        assert syscall_sequence(a) == syscall_sequence(b), case
        for mode, rows in (("default", a), ("primitive", b)):
            per_event.extend(output_row(case, mode, row, counts) for row in rows)
    groups = {}
    keys = ("case", "mode", "kind", "nr", "name")
    for row in per_event:
        group = tuple(row[key] for key in keys)
        aggregate = groups.setdefault(group, {key: row[key] if key in keys else 0 for key in row})
        for key, value in row.items():
            if key not in keys:
                aggregate[key] += value
    for filename, rows in (("E3-4-per-event.csv", per_event), ("E3-4-by-syscall.csv", list(groups.values()))):
        with (args.output / filename).open("x", newline="") as destination:
            writer = csv.DictWriter(destination, fieldnames=list(rows[0]))
            writer.writeheader()
            writer.writerows(rows)
    print("ROM injections by command:", counts)


if __name__ == "__main__":
    main()
