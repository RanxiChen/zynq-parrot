#!/usr/bin/env python3
import argparse
import hashlib
import json
import re
import subprocess
import tempfile
import time
from pathlib import Path
from contextlib import nullcontext


def digest(path):
    with path.open("rb") as source:
        return hashlib.file_digest(source, "sha256").hexdigest()


def run_case(args, label, elf, options, accepted, fault=None, target_args=(), input_path=None):
    evidence = args.out / label
    evidence.mkdir()
    paths = (args.runtime, args.sim, elf)
    if input_path is not None:
        paths += (input_path,)
    (evidence / "inputs.sha256").write_text(
        "".join(f"{digest(path)}  {path}\n" for path in paths))
    with tempfile.TemporaryDirectory(prefix="zf-vm-") as temporary, \
            (evidence / "rtl.log").open("wb") as rtl, \
            (evidence / "stdout.log").open("wb") as stdout, \
            (evidence / "host.log").open("w+b") as host:
        socket = Path(temporary) / "pcie.sock"
        sim_command = [args.sim, "pcie", socket]
        sim = subprocess.Popen(sim_command, cwd=evidence, stdout=rtl, stderr=rtl)
        result = "stall"
        status = None
        try:
            until = time.monotonic() + 30
            while not socket.is_socket() and sim.poll() is None and time.monotonic() < until:
                time.sleep(0.02)
            if not socket.is_socket():
                result = "simulator startup failed"
            else:
                command = [args.runtime, "--pcie-sim", socket, "--timeout-ms",
                           str(args.timeout * 1000), "--trace-commands", "commands.csv",
                           "--csv", "events.csv", *args.host_option, *options, elf, *target_args]
                (evidence / "command.json").write_text(
                    json.dumps([str(item) for item in command]) + "\n")
                with input_path.open("rb") if input_path else nullcontext(None) as stdin:
                    status = subprocess.run(command, cwd=evidence, stdin=stdin, stdout=stdout,
                                            stderr=host, timeout=args.timeout + 5).returncode
                host.seek(0)
                output = host.read().decode(errors="replace")
                trap = re.search(r"vm_trap mcause=(\d+) mepc=0x[0-9a-f]+ mtval=(0x[0-9a-f]+)", output)
                if fault:
                    result = ("pass" if trap and status == 125 and
                              (int(trap[1]), int(trap[2], 16)) == fault else "trap mismatch")
                elif status in accepted:
                    result = "pass (old mapping)" if status == 2 else "pass"
                else:
                    result = "unexpected trap" if trap else "data or transport error"
        except subprocess.TimeoutExpired:
            pass
        finally:
            sim.terminate()
            try:
                sim.wait(timeout=3)
            except subprocess.TimeoutExpired:
                sim.kill()
                sim.wait()
    cycles = re.findall(r"\bcycle(?:=|\s+)(\d+)", (evidence / "rtl.log").read_text(errors="replace"))
    return {"case": label, "result": result, "exit_status": status,
            "last_logged_rtl_cycle": int(cycles[-1]) if cycles else None}


def main():
    parser = argparse.ArgumentParser()
    parser.add_argument("runtime", type=Path)
    parser.add_argument("sim", type=Path)
    parser.add_argument("out", type=Path)
    parser.add_argument("--reference", type=Path, help="Spike reference directory for standard workloads")
    parser.add_argument("--repetitions", type=int, default=10)
    parser.add_argument("--workloads-only", action="store_true")
    parser.add_argument("--elf-dir", type=Path, default=Path("build/vm"))
    parser.add_argument("--nm", default="riscv64-unknown-elf-nm")
    parser.add_argument("--host-option", action="append", default=[])
    parser.add_argument("--timeout", type=int, default=300)
    args = parser.parse_args()
    for name in ("runtime", "sim", "out", "elf_dir"):
        setattr(args, name, getattr(args, name).resolve())
    args.out.mkdir(parents=True)
    rows = []

    def test(name, options=(), accepted=(0,), fault=None, label=None):
        elf = args.elf_dir / f"{name}.elf"
        row = run_case(args, label or name, elf, options, accepted, fault)
        rows.append(row)
        with (args.out / "summary.jsonl").open("a") as summary:
            summary.write(json.dumps(row) + "\n")
        print(json.dumps(row), flush=True)

    if not args.workloads_only:
        test("unmapped", ["--vm-trap-csrs"], fault=(13, 0x30000000))
        for name, permission, cause in (("ro-write", "9", 15), ("nx-fetch", "b", 12),
                                        ("supervisor-read", "3", 13)):
            symbols = subprocess.check_output([args.nm, args.elf_dir / f"{name}.elf"], text=True)
            address = next(int(line.split()[0], 16) for line in symbols.splitlines()
                           if line.endswith(" test_data"))
            test(name, ["--vm-trap-csrs", "--vm-data", permission], fault=(cause, address))
        for name in ("cross-4k", "heap-4k", "cross-2m", "heap-2m", "cross-sparse"):
            options = (["--vm-superpages"] if name.endswith("2m") else
                       ["--vm-sparse"] if name.endswith("sparse") else [])
            test(name, options)
        test("remap", ["--vm-remap", "fence"], label="remap-fence")
        test("remap", ["--vm-remap", "no-fence"], accepted=(0, 2), label="remap-no-fence")
    if args.reference:
        validate = Path(__file__).resolve().with_name("validate.py")
        reference = args.reference.resolve()
        for index in range(1, args.repetitions + 1):
            for case in ("demo", "read_input", "coremark"):
                for mode, flags in (("default", []), ("enabled", ["--vm-trap-csrs"])):
                    label = f"{case}-{mode}-{index:02}"
                    command = [str(validate), "--runtime", args.runtime, "--sim", args.sim,
                               "--reference", reference, "--evidence", args.out / label,
                               "--case", case, "--link", "pcie", "--trace-commands",
                               "--skip-stage1-checks", "--host-session-only", "--timeout", str(args.timeout)]
                    command.extend(f"--host-option={flag}" for flag in [*args.host_option, *flags])
                    with (args.out / f"{label}.console.log").open("wb") as console:
                        status = subprocess.run(command, cwd=reference.parent, stdout=console,
                                                stderr=subprocess.STDOUT).returncode
                    row = {"case": label, "result": "pass" if status == 0 else "validation failed"}
                    rows.append(row)
                    with (args.out / "summary.jsonl").open("a") as summary:
                        summary.write(json.dumps(row) + "\n")
                    print(json.dumps(row), flush=True)
    elif args.workloads_only:
        parser.error("--workloads-only requires --reference")
    return any(not row["result"].startswith("pass") for row in rows)


if __name__ == "__main__":
    raise SystemExit(main())
