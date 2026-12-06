#!/usr/bin/env python3
"""Compare measured W-1 wall-time savings with a fixed per-round-trip model."""
import argparse
import csv
import json
from pathlib import Path
from statistics import median
import sys


def estimate(out, rate_us):
    records = {}
    for line in (out / "runs.jsonl").read_text().splitlines():
        row = json.loads(line)
        records[row["case"]] = row
    for label, normal in records.items():
        parts = label.split("/")
        if len(parts) != 4 or parts[0] != "W1" or parts[2:] != ["normal", "count"]:
            continue
        name = parts[1]
        base = f"W1/{name}"
        counts = []
        dmas = []
        for mode in ("normal", "paired"):
            count_label = f"{base}/{mode}/count"
            count = records[count_label]
            if "run_round_trips" in count:
                counts.append(count["run_round_trips"])
                dmas.append(count["run_dma_trips"])
            else:
                with (out / count_label / "count.csv").open() as source:
                    transfers = [row for row in csv.DictReader(source) if row["call"] != "boot"]
                counts.append(len(transfers))
                dmas.append(sum(row["kind"] == "dma" for row in transfers))
        pairs = [(records[f"{base}/normal/{i}"], records[f"{base}/paired/{i}"]) for i in range(1,6)]
        observed = median((right["run_ns"] - left["run_ns"]) / 1000 for left,right in pairs)
        predicted = (counts[1] - counts[0]) * rate_us
        yield (name,*counts,*dmas,int(dmas[0]==dmas[1]),rate_us,predicted,observed,observed-predicted)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("results", type=Path)
    parser.add_argument("--round-trip-us", type=float, default=5.0)
    args = parser.parse_args()
    if args.round_trip_us <= 0:
        parser.error("round-trip time must be positive")
    output = csv.writer(sys.stdout)
    output.writerow(("workload","normal_trips","paired_trips","normal_dma","paired_dma",
                     "same_dma_count","assumed_round_trip_us","predicted_savings_us",
                     "median_pair_savings_us","residual_us"))
    output.writerows(estimate(args.results,args.round_trip_us))


if __name__ == "__main__":
    main()
