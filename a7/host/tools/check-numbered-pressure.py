#!/usr/bin/env python3
"""Validate numbered pressure output and its final reported total."""
import argparse
from collections import Counter
from pathlib import Path
import struct

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument("output", type=Path)
parser.add_argument("count", type=int)
args = parser.parse_args()
data = args.output.read_bytes()
if len(data) % 9 or not data:
    parser.exit(1, "Missing or truncated pressure records\n")
records = list(struct.iter_unpack("<cQ", data))
tag, reported = records.pop()
if tag != b"T" or any(tag != b"W" for tag, _ in records):
    parser.exit(1, "Invalid pressure record tag or missing total\n")
sequence = [number for _, number in records]
counts = Counter(sequence)
missing = sum(number not in counts for number in range(args.count))
duplicates = sum(count - 1 for count in counts.values())
out_of_order = sum(right < left for left, right in zip(sequence, sequence[1:]))
out_of_range = sum(number >= args.count for number in sequence)
print(f"expected={args.count} reported={reported} received={len(records)} "
      f"missing={missing} duplicates={duplicates} out_of_order={out_of_order} "
      f"out_of_range={out_of_range}")
raise SystemExit(int(reported != args.count or len(records) != args.count
                     or any((missing, duplicates, out_of_order, out_of_range))))
