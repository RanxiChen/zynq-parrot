#!/usr/bin/env python3
"""Compare one FASE RTL run with the reference of the same target ELF."""
import argparse
import csv
import sys
import json
from pathlib import Path
import subprocess
import time
import tempfile

from m1 import stable_coremark_output

# Legacy primitive ELF upload can exceed the default CSV field size.
csv.field_size_limit(sys.maxsize)


def wait_uart(simulator, path):
    until = time.monotonic() + 45
    while time.monotonic() < until and simulator.poll() is None:
        if path.exists():
            endpoint = path.read_text().strip()
            if endpoint:
                return endpoint
        time.sleep(0.02)
    raise RuntimeError("simulator did not open a UART PTY")


def compare(case, evidence, reference):
    expected_output = (reference / "plain/stdout.bin").read_bytes()
    output = (evidence / "stdout.bin").read_bytes()
    if case == "coremark":
        assert stable_coremark_output(output) == stable_coremark_output(expected_output), (
            f"CoreMark stable output differs: {output!r}")
    else:
        assert output == expected_output, f"output differs: {output!r}"

    with (reference / "trace/syscalls.csv").open() as recorded:
        expected = list(csv.DictReader(recorded))
    with (evidence / "events.csv").open() as recorded:
        trace = list(csv.DictReader(recorded))
    assert len(trace) > 1 and trace[0]["kind"] == "boot"
    observed = trace[1:]
    assert all(row["kind"] == "syscall" for row in observed)
    assert [row["id"] for row in observed] == [row["nr"] for row in expected], (
        "syscall sequences differ")

    coremark_reference = expected_output.splitlines(keepends=True)
    coremark_observed = output.splitlines(keepends=True)
    write_index = 0
    previous_cycles = 0
    dynamic_write_count = 0
    for got, want in zip(observed, expected):
        nr = int(got["id"])
        assert got["pc"] == want["pc"], (got, want)
        assert int(got["target_cycles"]) >= previous_cycles, got
        previous_cycles = int(got["target_cycles"])
        if nr in (57, 63, 64, 80, 93, 214):
            assert got["a0"] == want["a0"], (got, want)
        if case == "coremark" and nr == 64:
            reference_line = coremark_reference[write_index]
            output_line = coremark_observed[write_index]
            write_index += 1
            assert int(want["result"]) == len(reference_line), (want, reference_line)
            assert int(got["result"]) == len(output_line), (got, output_line)
            if output_line != reference_line:
                assert stable_coremark_output(output_line) == [], output_line
                dynamic_write_count += 1
                continue
        if nr in (63, 64):
            assert got["requested_io_bytes"] == want["a2"], (got, want)
            assert int(got["returned_io_bytes"]) == max(0, int(want["result"])), (got, want)
        assert got["result"] == want["result"], (got, want)

    if case == "coremark":
        clock_reads = [int(row["target_cycles"]) for row in observed if row["id"] == "169"]
        assert len(clock_reads) == 2 and clock_reads[1] > clock_reads[0], clock_reads
        # The runtime defaults to 50 MHz. Each timeval sample is rounded down
        # before the target computes their difference in microseconds.
        elapsed = clock_reads[1] // 50 - clock_reads[0] // 50
        actual_ticks = next(line for line in coremark_observed if line.startswith(b"Total ticks"))
        assert int(actual_ticks.split(b":", 1)[1]) == elapsed > 0, (clock_reads, actual_ticks)

    return {
        "syscalls": len(observed),
        "last_user_cycle": previous_cycles,
        "variable_coremark_writes": dynamic_write_count,
    }


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--runtime", type=Path, required=True)
    parser.add_argument("--sim", type=Path, required=True)
    parser.add_argument("--reference", type=Path, required=True)
    parser.add_argument("--evidence", type=Path, required=True)
    parser.add_argument("--case", required=True)
    parser.add_argument("--link", choices=("uart", "pcie"), default="uart")
    parser.add_argument("--poll", choices=("spin", "sleep"))
    parser.add_argument("--trace-commands", action="store_true")
    parser.add_argument("--no-dma-pages", action="store_true")
    parser.add_argument("--skip-stage1-checks", action="store_true")
    parser.add_argument("--page-words", action="store_true")
    parser.add_argument("--host-session-only", action="store_true",
                        help="stop the simulator after validating the Host session")
    parser.add_argument("--host-option", action="append", default=[])
    parser.add_argument("--timeout", type=int, default=3600)
    args = parser.parse_args()

    root = Path.cwd()
    evidence = args.evidence.resolve()
    reference = (args.reference / args.case).resolve()
    evidence.mkdir(parents=True, exist_ok=False)
    pcie = args.link == "pcie"
    endpoint_dir = tempfile.TemporaryDirectory(prefix="zf-")
    endpoint_file = Path(endpoint_dir.name) / ("link.sock" if pcie else "pty.txt")
    sim_command = [str(args.sim.resolve()), "pcie" if pcie else "--pty-file", str(endpoint_file)]
    (evidence / "sim-command.json").write_text(json.dumps(sim_command, indent=2) + "\n")
    spike_command = json.loads((reference / "plain/command.json").read_text())
    elf_index = next(index for index, value in enumerate(spike_command) if value.endswith(".elf"))
    app = [str((root / spike_command[elf_index]).resolve()), *spike_command[elf_index + 1:]]
    expected_status = int((reference / "plain/exit-status").read_text())
    input_name = "input.bin" if args.case in ("read_input", "page_roundtrip") else "empty.bin"

    if (reference / "input.bin").exists():
        input_path = reference / "input.bin"
    else:
        input_path = reference.parent / input_name

    with (evidence / "rtl.log").open("wb") as rtl_log:
        simulator = subprocess.Popen(sim_command, cwd=evidence, stdout=rtl_log,
                                     stderr=subprocess.STDOUT)
        try:
            if pcie:
                until = time.monotonic() + 60
                while not endpoint_file.is_socket() and time.monotonic() < until and simulator.poll() is None:
                    time.sleep(0.02)
                if not endpoint_file.is_socket():
                    raise RuntimeError("simulator did not open the PCIe socket")
                endpoint = str(endpoint_file)
            else:
                endpoint = wait_uart(simulator, endpoint_file)
            command = [str(args.runtime.resolve()), "--pcie-sim" if pcie else "--uart",
                       endpoint, "--csv", str(evidence / "events.csv"), "--timeout-ms", "600000"]
            command.extend(args.host_option)
            if args.page_words:
                command.append("--page-words")
            if args.poll:
                command.extend(("--poll", args.poll))
            if args.no_dma_pages:
                command.append("--no-dma-pages")
            if args.trace_commands:
                command.extend(("--trace-commands", str(evidence / "commands.csv")))
            command.extend(app)
            (evidence / "host-command.json").write_text(json.dumps(command, indent=2) + "\n")
            with input_path.open("rb") as program_input, \
                    (evidence / "stdout.bin").open("wb") as output, \
                    (evidence / "host.log").open("wb") as host_log:
                status = subprocess.run(command, stdin=program_input, stdout=output,
                                        stderr=host_log, timeout=args.timeout).returncode
            (evidence / "exit-status").write_text(f"{status}\n")
        finally:
            host_session_stop = args.host_session_only and simulator.poll() is None
            if (not pcie and simulator.poll() is None) or host_session_stop:
                simulator.terminate()
            try:
                simulator.wait(timeout=10)
            except subprocess.TimeoutExpired:
                simulator.kill()
                simulator.wait()
            (evidence / "sim-status").write_text(f"{simulator.returncode}\n")
    assert simulator.returncode == 0 or (host_session_stop and simulator.returncode == -15), f"simulator exit {simulator.returncode}"
    assert status == expected_status, f"target exit {status}, expected {expected_status}"
    summary = compare(args.case, evidence, reference)
    if pcie and not args.skip_stage1_checks:
        rtl_log = (evidence / "rtl.log").read_text()
        assert "PASS new CLK after reset in a PGWT frame" in rtl_log, rtl_log
        event_log = (evidence / "events.csv").read_text()
        if args.page_words:
            assert "XDMA_" not in event_log and "PGRD" not in event_log and "PGWT" not in event_log
        else:
            assert "XDMA_H2C" in event_log
            if args.case == "page_roundtrip":
                assert "XDMA_C2H" in event_log
    if args.trace_commands:
        with (evidence / "command-timing.json").open("w") as output:
            subprocess.run([str(Path(__file__).with_name("analyze-command-trace.py").resolve()),
                            str(evidence / "commands.csv")], stdout=output, check=True)
    summary["exit"] = status
    (evidence / "result.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(f"PASS {args.case} {evidence}: {summary}", flush=True)


if __name__ == "__main__":
    main()
