#!/usr/bin/env python3
"""Decompose complete syscall traces and report nanosecond distributions."""
import argparse
from collections import defaultdict
import csv
import json
import math
from pathlib import Path
from statistics import median


def measure(event, commands):
    start, begin, end, resume = times(event)
    if not start <= begin <= end <= resume:
        raise ValueError("Invalid syscall timestamps")
    if not commands or commands[0]["name"] != "NEXT":
        raise ValueError("Missing NEXT")
    if times(commands[0])[-1] > start or commands[-1]["name"] not in ("REDIR", "HALT"):
        raise ValueError("Missing or invalid syscall boundaries")

    cursor = start
    host = gap = transfer = send = wait = receive = dma = 0

    def split_idle(left, right):
        inside = max(0, min(right, end) - max(left, begin))
        return inside, right - left - inside

    for row in commands[1:]:
        tx, sent, first, rx = times(row)
        if not cursor <= tx <= rx <= resume:
            raise ValueError("Overlapping or out-of-window command")
        service, idle = split_idle(cursor, tx)
        host += service
        gap += idle
        transfer += rx - tx
        if row["kind"] == "dma":
            dma += rx - tx
        else:
            if not tx <= sent <= first <= rx:
                raise ValueError("Invalid wire phase timestamps")
            send += sent - tx
            wait += first - sent
            receive += rx - first
        cursor = rx
    service, idle = split_idle(cursor, resume)
    host += service
    gap += idle
    window = resume - start
    residual = window - (host + transfer + gap)
    return dict(window=window, host_service=host, transfer=transfer, host_gap=gap,
                send=send, wait_first=wait, receive=receive, dma=dma, closure=residual)


def times(row):
    return tuple(int(row[key]) for key in ("start_ns", "sent_ns", "first_ns", "end_ns"))


def analyze(path):
    calls = defaultdict(list)
    events = {}
    summary = None
    with path.open() as stream:
        for row in csv.DictReader(stream):
            call = row["call"]
            if row["kind"] == "summary":
                summary = int(row["tx_bytes"])
            elif row["kind"] == "syscall":
                if call in events:
                    raise ValueError(f"Duplicate syscall row {call}")
                events[call] = row
            elif call != "boot":
                calls[call].append(row)
    if summary is None or summary:
        raise ValueError(f"Incomplete trace, dropped rows={summary}")
    if not events or events.keys() != calls.keys():
        raise ValueError("Missing events or command rows")
    groups = defaultdict(list)
    for call, event in events.items():
        results = measure(event, calls[call])
        if results["closure"]:
            raise ValueError(f"Syscall {call} has a nonzero closure error")
        groups[f'{event["tx_bytes"]}:{event["name"]}'].append(results)
    return {name: {"count": len(rows), "ns": {
        metric: distribution([row[metric] for row in rows]) for metric in rows[0]
    }} for name, rows in groups.items()}


def distribution(samples):
    samples.sort()
    return {"median": median(samples), "p95": samples[math.ceil(.95 * len(samples)) - 1]}


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("trace", type=Path)
    args = parser.parse_args()
    print(json.dumps(analyze(args.trace), indent=2))
