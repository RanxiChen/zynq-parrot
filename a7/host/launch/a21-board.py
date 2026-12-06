#!/usr/bin/env python3
"""Run the A21 PCIe workload matrix after FPGA programming and DDR checks."""
import argparse
import csv
from decimal import Decimal, InvalidOperation
import hashlib
import json
import math
import os
from pathlib import Path
import re
import shutil
from statistics import median
import subprocess
import sys
import time


def matrix(workloads, paired_dumps=False, io_cases=()):
    for case in workloads:
        name = case["name"]
        for repetition in range(1, 6):
            modes = ("normal", "paired") if repetition % 2 else ("paired", "normal")
            for mode in modes:
                yield f"W1/{name}/{mode}/{repetition}", case, mode, "wall"
        for mode in ("normal", "paired"):
            yield f"W1/{name}/{mode}/count", case, mode, "count"
            yield f"W1/{name}/{mode}/trace", case, mode, "all"

        if name in ("coremark-2000", "gemm"):
            for repetition in range(1, 6):
                settings = ("off", "wall", "all")
                offset = (repetition - 1) % len(settings)
                for setting in settings[offset:] + settings[:offset]:
                    yield f"W2/{name}/{setting}/{repetition}", case, "normal", setting
        if "dump_elf" in case:
            for repetition in range(1, 6):
                yield f"W3/{name}/wall/{repetition}", case, "normal", "wall"
            yield f"W3/{name}/dump", case, "normal", "dump"

    if paired_dumps:
        # Append the new trials so the original 232 remain a resumable prefix.
        for case in workloads:
            if "dump_elf" not in case:
                continue
            dump_case = {**case, "elf": case["dump_elf"], "paired_dump": True}
            name = case["name"]
            for repetition in range(1, 6):
                modes = ("normal", "paired") if repetition % 2 else ("paired", "normal")
                for mode in modes:
                    yield f"W1/{name}-dump/{mode}/{repetition}", dump_case, mode, "wall"
            for mode in ("normal", "paired"):
                yield f"W1/{name}-dump/{mode}/count", dump_case, mode, "event-count"

    for case in io_cases:
        name = case["name"]
        for repetition in range(1, 6):
            modes = ("normal", "paired") if repetition % 2 else ("paired", "normal")
            for mode in modes:
                yield f"W1/{name}/{mode}/{repetition}", case, mode, "wall"
        for mode in ("normal", "paired"):
            yield f"W1/{name}/{mode}/count", case, mode, "event-count"


def read_csv(path):
    with path.open() as source:
        return list(csv.DictReader(source))


def verify_trace(path):
    dropped = None
    with path.open() as source:
        for row in csv.DictReader(source):
            if dropped is not None:
                raise RuntimeError(f"data after trace summary: {path}")
            if row["kind"] == "summary" and row["name"] == "dropped":
                dropped = int(row["tx_bytes"])
            if row["name"] == "CLK":
                raise RuntimeError(f"unexpected calibration command: {path}")
    if dropped != 0:
        raise RuntimeError(f"missing or nonzero dropped-record count: {path}")


def summarize(out, records):
    groups = {}
    for row in records:
        parts = row["case"].split("/")
        if not parts[-1].isdigit():
            continue
        groups.setdefault("/".join(parts[:-1]), []).append(row)
    with (out / "summary.csv").open("w", newline="") as dest:
        writer = csv.writer(dest)
        writer.writerow(("group", "samples", "metric", "median", "min", "max"))
        for group, rows in groups.items():
            for metric in ("load_ns", "run_ns", "total_ns", "uclk", "external_ns"):
                samples = [int(row[metric]) for row in rows if metric in row]
                if samples:
                    writer.writerow((group, len(samples), metric,
                                     median(samples), min(samples), max(samples)))


def verify_package(package):
    subprocess.run(["sha256sum", "--strict", "-c", "SHA256SUMS"], cwd=package,
                   check=True, stdout=subprocess.DEVNULL)


def digest(path):
    with path.open("rb") as source:
        return hashlib.file_digest(source, "sha256").hexdigest()


def compare_dump(actual, expected, evidence, full_proof=None):
    differences = []
    verdict = {"strict_equal": actual == expected, "differences": differences, "passed": True}
    if actual == expected:
        return verdict

    # Each upstream dump has named arrays. Preserve the delimiters and whitespace,
    # including FDTD's footer appearing between arrays.
    sections = re.compile(rb"^begin dump: ([^\n]+)\n(.*?)^end   dump: \1\n", re.M | re.S)

    def parse(data):
        arrays = []
        def replace(match):
            tokens = match[2].split()
            arrays.append((match[1].decode("ascii"), tokens))
            return b"begin dump: " + match[1] + b"\n" + re.sub(rb"\S+", b"#", match[2]) + b"end   dump: " + match[1] + b"\n"
        return sections.sub(replace, data), arrays

    structure, got = parse(actual)
    reference_structure, want = parse(expected)
    if structure != reference_structure or not got or len(got) != len(want):
        return {**verdict, "passed": False, "reason": "array structure or element count differs"}
    for (name, values), (_, reference) in zip(got, want, strict=True):
        for index, (a, b) in enumerate(zip(values, reference, strict=True)):
            if a == b:
                continue
            actual_value, expected_value = a.decode("ascii"), b.decode("ascii")
            try:
                delta = abs(Decimal(actual_value) - Decimal(expected_value))
                within_limit = delta.is_finite() and delta <= Decimal("0.01")
            except InvalidOperation:
                delta, within_limit = None, False
            proof = evidence.get((name, index, actual_value, expected_value)) or full_proof
            differences.append({"array": name, "index": index, "actual": actual_value,
                                "expected": expected_value, "abs_delta": str(delta),
                                "within_limit": within_limit, "evidence": proof})
            verdict["passed"] &= within_limit and bool(proof)
    return verdict


def judge(package, out, platform, case, setting, row, evidence):
    dest = out / row["case"]
    errors = []
    if row["exit_status"] != case["exit"]:
        errors.append(f"target exit {row['exit_status']}, expected {case['exit']}")
    stdout = (dest / "stdout.bin").read_bytes()
    stderr = (dest / "stderr.log").read_bytes()
    if setting == "dump" or case.get("paired_dump"):
        ref = (package / case["dump_reference"]).read_bytes()
        entry = evidence.get(platform, {}).get(case["name"], {})
        proofs = {}
        full_proof = None
        if entry and entry["elf_sha256"] == digest(package / case["dump_elf"]):
            for proof in entry["differences"]:
                key = (proof["array"], proof["index"], proof["cva6"], proof["spike"])
                proofs[key] = proof["evidence"]
            replay = entry.get("replay", {})
            if (replay.get("actual_sha256") == hashlib.sha256(stderr).hexdigest() and
                    replay.get("reference_sha256") == hashlib.sha256(ref).hexdigest()):
                full_proof = replay["evidence"]
        dump = compare_dump(stderr, ref, proofs, full_proof)
        dump["difference_count"] = len(dump["differences"])
        (dest / "dump-judgment.json").write_text(json.dumps(dump, indent=2) + "\n")
        if stdout or not dump["passed"]:
            errors.append("dump adjudication failed")
        row["dump_difference_count"] = dump["difference_count"]
    elif "stdout" in case:
        expected = (package / case["stdout"]).read_bytes()
        if case["name"] == "coremark-2000":
            from m1 import stable_scored_coremark_output
            matched = (stable_scored_coremark_output(stdout) == stable_scored_coremark_output(expected)
                       and b"Correct operation validated." in stdout)
        else:
            matched = stdout == expected
        expected_stderr = (package / case["stderr"]).read_bytes() if "stderr" in case else b""
        if not matched or stderr != expected_stderr:
            errors.append("workload output differs")
        if case.get("verify_gunzip"):
            recovered = subprocess.run(["gunzip", "-c", dest / "stdout.bin"],
                                       capture_output=True)
            if recovered.returncode or recovered.stdout != (package / case["stdin"]).read_bytes():
                errors.append("gunzip did not recover the input")
    else:
        seconds = float(stdout.strip())
        if not math.isfinite(seconds) or seconds < 0 or stderr:
            errors.append("invalid kernel timing output")
    if setting in ("wall", "all", "dump"):
        wall, = read_csv(dest / "wall.csv")
        row.update({metric: int(wall[metric]) for metric in ("load_ns", "run_ns", "total_ns", "uclk")})
        if (int(wall["exit_status"]) != row["exit_status"] or
                row["load_ns"] + row["run_ns"] != row["total_ns"] or row["uclk"] <= 0):
            errors.append("invalid wall-time record")
    if setting == "all":
        verify_trace(dest / "commands.csv")
        verify_trace(dest / "syscalls.csv")
    if setting == "count":
        verify_trace(dest / "count.csv")
    if setting == "event-count":
        # BAR-only primitive mode can list every boot command in one CSV field.
        csv.field_size_limit(sys.maxsize)
        count = 0
        dma = 0
        syscalls = 0
        with (dest / "events.csv").open() as source:
            reader = csv.DictReader(source)
            boot = next(reader, None)
            if not boot or boot["kind"] != "boot":
                errors.append("missing boot event")
            for event in reader:
                if event["kind"] != "syscall":
                    errors.append("unexpected non-syscall event")
                    break
                count += int(event["round_trips"])
                syscalls += 1
                for cmd in event["commands"].split():
                    name, _, repeats = cmd.partition("*")
                    if name == "CLK":
                        errors.append("unexpected calibration command")
                        break
                    if name.startswith("XDMA_"):
                        dma += int(repeats or "1")
        if not syscalls:
            errors.append("missing syscall events")
        row.update(run_round_trips=count, run_dma_trips=dma, syscalls=syscalls)
    return errors


def record_judgment(package, out, platform, case, setting, row, evidence, errors):
    try:
        if not errors:
            errors.extend(judge(package, out, platform, case, setting, row, evidence))
    except (OSError, RuntimeError, ValueError, KeyError) as error:
        errors.append(str(error))
    row["passed"] = not errors
    row["errors"] = errors
    if errors:
        print(f"{row['case']}: FAIL {'; '.join(errors)}", flush=True)
    return row


def load_prefix(args, package, workloads, jobs, out, evidence):
    previous = args.resume_from.resolve()
    old_package = args.previous_package.resolve()
    verify_package(old_package)
    subprocess.run(["sha256sum", "--strict", "-c", "SHA256SUMS"], cwd=previous,
                   check=True, stdout=subprocess.DEVNULL)
    identity = {"bin/zfase", "bin/pcie-reset", "workloads.json"}
    for case in workloads:
        identity.update(case[key] for key in ("elf", "stdin", "stdout", "dump_elf", "dump_reference")
                        if key in case)
    for path in sorted(identity):
        if digest(package / path) != digest(old_package / path):
            raise RuntimeError(f"resume input differs: {path}")
    if (previous / "host-commit.txt").read_bytes() != (old_package / "host-commit.txt").read_bytes():
        raise RuntimeError("original package does not match result provenance")
    old_records = [json.loads(line) for line in (previous / "runs.jsonl").read_text().splitlines()]
    if len(old_records) > len(jobs):
        raise RuntimeError("old results exceed matrix size")
    picked = []
    for row, (label, case, _, setting) in zip(old_records, jobs):
        if row["case"] != label:
            raise RuntimeError(f"old results are not a contiguous prefix: {label}")
        shutil.copytree(previous / label, out / label)
        picked.append(record_judgment(package, out, args.platform, case, setting, dict(row), evidence, []))
    provenance = {"rejudged_runs": len(picked), "previous_commit": (previous / "host-commit.txt").read_text().strip(),
                  "host_sha256": digest(package / "bin/zfase")}
    (out / "resume.json").write_text(json.dumps(provenance, indent=2) + "\n")
    external = ("endpoint.txt", "uname.txt")
    for name in external:
        shutil.copy2(previous / name, out / ("previous-" + name))
    return picked


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("platform", choices=("boom", "cva6", "blackparrot"))
    parser.add_argument("out", type=Path)
    parser.add_argument("--plan", action="store_true")
    parser.add_argument("--paired-dumps", action="store_true")
    parser.add_argument("--resume-from", type=Path)
    parser.add_argument("--previous-package", type=Path)
    parser.add_argument("--rejudge-only", action="store_true")
    args = parser.parse_args()
    if bool(args.resume_from) != bool(args.previous_package) or (args.rejudge_only and not args.resume_from):
        parser.error("resume requires both --resume-from and --previous-package")
    package = Path(__file__).resolve().parents[1]
    workloads = json.loads((package / "workloads.json").read_text())
    io_manifest = package / "io-workloads.json"
    io_cases = json.loads(io_manifest.read_text()) if io_manifest.exists() else []
    jobs = list(matrix(workloads, args.paired_dumps or bool(io_cases), io_cases))
    if args.plan:
        for label, _, _, _ in jobs:
            print(label)
        return

    sys.path.insert(0, str(package / "tools"))
    verify_package(package)
    evidence = json.loads((package / "launch/a21-fp-evidence.json").read_text())
    out = args.out.resolve()
    out.mkdir()
    results = load_prefix(args, package, workloads, jobs, out, evidence) if args.resume_from else []
    if args.rejudge_only:
        (out / "host-commit.txt").write_bytes((package / "host-commit.txt").read_bytes())
        (out / "runs.jsonl").write_text("".join(json.dumps(row) + "\n" for row in results))
        summarize(out, results)
        return not all(row["passed"] for row in results)
    endpoints = subprocess.check_output(["lspci", "-Dn", "-d", "10ee:9038"], text=True)
    lines = endpoints.splitlines()
    if len(lines) != 1:
        raise RuntimeError("expected exactly one A16 PCIe endpoint")
    bdf = lines[0].split()[0]
    device = Path("/sys/bus/pci/devices") / bdf
    bar = device / "resource0"
    h2c, c2h = Path("/dev/xdma0_h2c_0"), Path("/dev/xdma0_c2h_0")
    if args.platform != "blackparrot":
        for node in (h2c, c2h):
            path = subprocess.check_output(["udevadm", "info", "-q", "path", "-n", node], text=True)
            if f"/{bdf}/" not in path or not node.is_char_device():
                raise RuntimeError(f"unexpected XDMA device: {node}")
    (out / "endpoint.txt").write_text(subprocess.check_output(
        ["lspci", "-D", "-s", bdf, "-vv"], text=True))
    (out / "uname.txt").write_text(" ".join(os.uname()) + "\n")
    (out / "host-commit.txt").write_bytes((package / "host-commit.txt").read_bytes())
    cpu = int(os.environ.get("ZFASE_CPU", min(os.sched_getaffinity(0))))
    command_base = ["taskset", "-c", str(cpu), str(package / "bin/zfase"),
                    "--pcie", str(bar), str(h2c), str(c2h), "--poll", "spin"]
    if args.platform == "blackparrot":
        command_base.append("--no-dma-pages")

    with (out / "runs.jsonl").open("w") as manifest:
        for row in results:
            manifest.write(json.dumps(row) + "\n")
        manifest.flush()
        start_index = len(results)
        for index, (label, case, mode, setting) in enumerate(jobs[start_index:], start_index + 1):
            dest = out / label
            dest.mkdir(parents=True)
            print(f"{index}/{len(jobs)} {label}", flush=True)
            row = {"case": label, "exit_status": None}
            errors = []
            try:
                with (dest / "reset.log").open("wb") as reset:
                    subprocess.run([package / "bin/pcie-reset", bar], check=True,
                                   stdout=reset, stderr=subprocess.STDOUT, timeout=30)
                flags = []
                if mode == "paired":
                    flags.append("--primitive-paired")
                if case.get("stack_kib"):
                    flags.extend(("--stack-kib", str(case["stack_kib"])))
                if setting in ("wall", "all", "dump"):
                    flags.extend(("--wall-time", str(dest / "wall.csv")))
                if args.platform == "blackparrot" and "stack_kib" in case and setting in ("count", "all"):
                    # The BAR-only primitive mode expands every uploaded page.
                    flags.extend(("--trace-capacity", str(3 << 20)))
                if setting == "count":
                    flags.extend(("--count-commands", str(dest / "count.csv")))
                if setting == "event-count":
                    flags.extend(("--csv", str(dest / "events.csv")))
                if setting == "all":
                    flags.extend(("--trace-syscalls", str(dest / "syscalls.csv"),
                                  "--trace-commands", str(dest / "commands.csv")))
                elf = case["dump_elf"] if setting == "dump" else case["elf"]
                command = [*command_base, *flags, str(package / elf), *case["args"]]
                (dest / "command.json").write_text(json.dumps(command) + "\n")
                with (package / case["stdin"]).open("rb") as stdin, \
                     (dest / "stdout.bin").open("wb") as stdout, \
                     (dest / "stderr.log").open("wb") as stderr:
                    start = time.clock_gettime_ns(time.CLOCK_MONOTONIC_RAW)
                    status = subprocess.run(command, stdin=stdin, stdout=stdout,
                                            stderr=stderr, timeout=1200).returncode
                    external = time.clock_gettime_ns(time.CLOCK_MONOTONIC_RAW) - start
                row = {"case": label, "external_ns": external, "exit_status": status}
                (dest / "exit-status").write_text(f"{status}\n")
            except (OSError, subprocess.SubprocessError) as error:
                errors.append(str(error))
            record_judgment(package, out, args.platform, case, setting, row, evidence, errors)
            manifest.write(json.dumps(row) + "\n")
            manifest.flush()
            results.append(row)
    summarize(out, results)
    return not all(row["passed"] for row in results)


if __name__ == "__main__":
    raise SystemExit(main())
