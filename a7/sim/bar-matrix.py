#!/usr/bin/env python3
"""Compare the RTL BAR, fixed microcode and BlackParrot against Spike+pk."""
from concurrent.futures import ThreadPoolExecutor
import json
from pathlib import Path
import shutil
import subprocess
import sys
import time

workspace = Path(__file__).resolve().parents[3]
sys.path.insert(0, "/home/chen/zfase-sw/tools")
from validate import compare

reference = workspace / "evidence/p0-elf/spike-pk"
rom = Path("src/main/resources/fase_ctrl_microcode.hex")
simulator = workspace / "build/bar/Va7_run"
host = workspace / "build/host-portable/zfase"


def run(case, evidence):
    expected = reference / case
    result = evidence / case
    result.mkdir()
    (result / rom.parent).mkdir(parents=True)
    shutil.copy2(workspace / "ctrl-v1" / rom, result / rom)
    endpoint = result / "link.sock"
    app = json.loads((expected / "plain/command.json").read_text())
    elf = next(i for i, value in enumerate(app) if value.endswith(".elf"))
    command = [host, "--pcie-sim", endpoint.name, "--no-dma-pages", "--csv", "events.csv",
               "--timeout-ms", "900000", *app[elf:]]
    (result / "host-command.json").write_text(json.dumps(list(map(str, command)), indent=2))
    with (result / "rtl.log").open("wb") as log:
        process = subprocess.Popen([simulator, endpoint.name], cwd=result,
                                   stdout=log, stderr=subprocess.STDOUT)
        try:
            until = time.monotonic() + 30
            while not endpoint.is_socket() and process.poll() is None and time.monotonic() < until:
                time.sleep(0.02)
            assert endpoint.is_socket()
            input_name = "input.bin" if case == "read_input" else "empty.bin"
            with (reference / input_name).open("rb") as stdin, \
                    (result / "stdout.bin").open("wb") as stdout, \
                    (result / "host.log").open("wb") as stderr:
                run_status = subprocess.run(command, cwd=result, stdin=stdin, stdout=stdout,
                                            stderr=stderr, timeout=1200).returncode
            (result / "exit-status").write_text(f"{run_status}\n")
            assert process.wait(timeout=10) == 0
        finally:
            if process.poll() is None:
                process.terminate()
                process.wait(timeout=10)
    assert run_status == int((expected / "plain/exit-status").read_text())
    summary = compare(case, result, expected)
    events = (result / "events.csv").read_text()
    assert "XDMA_" not in events and "PGWT" in events and "PGZERO" in events
    summary["exit"] = run_status
    (result / "result.json").write_text(json.dumps(summary, indent=2) + "\n")
    print(f"PASS BAR-only {case} {result}: {summary}", flush=True)


evidence = Path(sys.argv[1]).resolve()
cases = sys.argv[2:]
evidence.mkdir(exist_ok=False)
with ThreadPoolExecutor(max_workers=len(cases)) as pool:
    results = [pool.submit(run, case, evidence) for case in cases]
    for result in results:
        result.result()
