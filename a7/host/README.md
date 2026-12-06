# zfase Host runtime

Host runtime for statically linked RV64GC newlib/libgloss programs. The Host
loads the ELF, builds Sv39 mappings, and services write, read, exit, brk, fstat,
close and gettimeofday. Development branch: `main`, based on `zfase-main@37b65a5`.

## Build and launch

```sh
cmake -S . -B build -DCMAKE_BUILD_TYPE=Release
cmake --build build -j
```

| Core | PCIe | UART |
| --- | --- | --- |
| BOOM | `launch/boom-pcie.sh ELF [ARGS...]` | `ZFASE_UART=/dev/ttyUSB0 launch/boom-uart.sh ELF [ARGS...]` |
| CVA6 | `launch/cva6-pcie.sh ELF [ARGS...]` | `ZFASE_UART=/dev/ttyUSB0 launch/cva6-uart.sh ELF [ARGS...]` |
| BlackParrot | `launch/blackparrot-pcie.sh ELF [ARGS...]` | `ZFASE_UART=/dev/ttyUSB0 launch/blackparrot-uart.sh ELF [ARGS...]` |

Set `ZFASE` to override the Host binary. For PCIe, set `ZFASE_BAR`,
`ZFASE_H2C`, and `ZFASE_C2H` when the device paths differ. The BlackParrot
PCIe launcher selects BAR-only via `--no-dma-pages`. Busy polling is the default.
Pass Host options before the ELF. For PCIe RTL simulation use
`build/zfase --pcie-sim SOCKET [OPTIONS...] ELF [ARGS...]`.

## Running and measuring

Normal runs use the combined controller commands and the platform's page DMA
setting. The following outputs are opt-in.

- `--wall-time FILE` records load (before HALT to initial REDIR ACK), run
  (initial REDIR ACK to exit HALT ACK), total nanoseconds, exit status, and
  the UCLK delta already sampled by the syscall runtime. Three
  CLOCK_MONOTONIC_RAW reads define the two intervals. Output is written once
  when the target exits.
- `--trace-syscalls FILE` records NEXT received, service start, service end,
  and resume ACK (HALT ACK on exit).
- `--trace-commands FILE` records the A16 command timings and poll counts.
  By itself it retains A16's combined trace format. With `--trace-syscalls`,
  syscall timing rows go to the separate file.
- `--count-commands FILE` records commands and DMA round trips with zeroed
  timing fields. Use a separate run with measurement and diagnostic options
  disabled. The count and timing traces are buffered and report dropped rows
  as `summary,dropped`.
- `--csv FILE` retains the event and syscall-sequence CSV used by the earlier
  regression scripts. `--check-registers` checks the integer register file
  across service handling, excluding a0. Run it separately from performance
  and count acquisition.

`--trace-capacity ROWS` can increase the command/count buffer for larger
BAR-only uploads. The default is 1,048,576 rows.

The A16 timings use Host timestamps and do not issue CLK calibration commands.
`--probe-counters` explicitly issues counter probes and is a diagnostic option.

## Primitive comparison

- `--primitive` reproduces E3-4. It suppresses page DMA and page commands.
  MEMRD/MEMWT use REGRD, REGWT and injected loads/stores and fences. For
  partial writes the Host reads and merges the word. The Host saves and restores
  x5/x6 around physical transfers. MMU, FTLB and SYNCI are implemented by
  injected SATP writes, SFENCE.VMA and FENCE.I. HALT, NEXT, REDIR and UCLK
  still serve their original roles.
- `--primitive-paired` uses the same primitive controller commands and follows
  the normal run's XDMA policy. For a pair, use the same launcher and
  `--no-dma-pages` setting in both runs and add `--primitive-paired` to one
  run. Eligible aligned whole pages can use XDMA on both sides.
- `--page-words` uses the original combined MEMRD/MEMWT commands in 8-byte
  chunks. The three memory mode options are mutually exclusive.

## VM and counter experiments

A17 provides `--vm-superpages`, `--vm-sparse`, `--vm-data MODE`,
`--vm-clear-ad`, `--vm-remap fence|no-fence`, `--vm-reserved-nonleaf`,
`--vm-nonleaf-adu a|d|u`, and `--vm-trap-csrs`. Build the A17 ELFs with
`target/vm/build.sh` and run `tools/vm-regression.py`.
A20's `--measure-window` reports matched UCLK and mcycle from a marked
workload, with examples under `target/perf/`. `--enable-user-cycle` enables
target rdcycle access. `tools/a15-curve.cpp` provides the BAR/XDMA benchmark.

## A21 regression

Use `tools/a21-regression.sh SIM SPIKE_REFERENCE OUT CORE`, with `CORE` set
to `boom`, `cva6`, `blackparrot`, or `uart`. The PCIe matrix defaults to
separate count and timing runs for normal and paired modes. List target cases
after `CORE` to run a subset. Set `A21_MODES=paired-registers` for the
register check or `A21_MODES=primitive-count` with BOOM for the E3-4 replay.
For the BlackParrot CoreMark case the runner uses an extended NEXT deadline
specific to RTL simulation.

`tools/a21-audit.py OUT A16_CASES` checks the three workloads against A16.
For BOOM, also pass `--e34 E34_PRIMITIVE_CASES` to check E3-4 round trips.
It verifies the normal and paired command-count runs, the timing files, and
the result of `demo-paired-registers`.

## PolyBench/C

The vendor tree in `third_party/polybench` is the original 4.2.1-beta
archive from [the PolyBench releases](https://sourceforge.net/projects/polybench/files/polybench-c-4.2.1-beta.tar.gz/download).
The archive SHA-256 is
`426519ee8443a5f2175de6a3e9328cda8917a5e33053d0e8f59855ab56d689a4`.

```sh
make -C target polybench RISCV_PREFIX=/home/chen/FUN/riscv/bin/riscv64-unknown-elf-
make -C target polybench POLYBENCH_DATASET=MEDIUM RISCV_PREFIX=/home/chen/FUN/riscv/bin/riscv64-unknown-elf-
```

Both builds use upstream stack arrays and disable the upstream 32 MiB cache
flush. Stack arrays avoid newlib's unavailable `posix_memalign`. Separate
executables expose PolyBench's own timer or dump the entire live-out arrays.
`--stack-kib KIB` enlarges the stack for the MEDIUM board runs, with the
same 64 KiB default for existing workloads. `tools/pack-a21.py` computes
per-kernel allowances from compiler stack-usage records and packages the
Spike/pk references. `tools/a21-polybench-reference.py` checks the syscall
set before RTL or board runs.

## A21 board package

After programming the approved platform image, checking DDR calibration with
the PCIe Host off, and starting the Host, unpack the A21 package and run the
matrix for the loaded platform. The package uses the existing A16 soft reset
between workloads.

```sh
sha256sum -c SHA256SUMS
sudo python3 launch/a21-board.py cva6 ../a21-cva6-results
sudo bash launch/a16-pack-results.sh ../a21-cva6-results ../a21-cva6-results.tar.gz
```

Use `--plan` to inspect the matrix without accessing PCIe. The output includes
per-run raw evidence, UCLK and wall-time measurements, and group medians and
ranges. W-2 collects external wall time with all measurement disabled, with
wall time only, and with all timing options enabled.

## Thesis tags

| Tags | Evidence |
| --- | --- |
| `thesis/a15-cva6` | A15 CVA6 short transfers |
| `thesis/a16-e5-{boom,cva6,blackparrot}` | A16 E5 Host runtime build |
| `thesis/e3-4-primitive` | E3-4 measured Host snapshot |
| `thesis/e3-4-primitive-source` | Original A4-P0 primitive implementation |
| `thesis/a17` | Nonleaf PTE replay |
| `thesis/a20-clock`, `thesis/a20-window` | Parked-counter probe and paired-window pilot |

## Historical branches

| Branch | Purpose | Integration in main |
| --- | --- | --- |
| `master` | Early runtime and validation | History retained |
| `zfase-main` | A16 polling and tracing base | Base commit 37b65a5 |
| `feat/a1-m0-host` | Initial PCIe integration | Through A16 base |
| `feat/a4p0-host` | Primitive mode, regressions and JTAG experiments | Primitive mode and summary script |
| `feat/a4p0-bootstrap` | E3-4 and E5-4 evidence snapshot | Evidence only |
| `feat/a4p2-acceptance` | Link measurements | Evidence only |
| `feat/a15-bar-dma-curve` | BAR/XDMA curve | Measurement tool through A16 base |
| `feat/a17-vm-cases` | Sv39 probes | VM and regression commits |
| `feat/a20-perf` | Translation performance and measurement checks | Counter probes, window measurement and workload variants |
| `feat/zfase-host-primitive` | Historical PCIe base ref | Base history |
