#!/usr/bin/env bash
# Use existing simulator binaries and a Spike reference package.
set -euo pipefail
root=$(cd -- "$(dirname -- "$0")/.." && pwd)
sim=$(realpath "$1")
reference=$(realpath "$2")
out=$(realpath -m "$3")
core=$4
mkdir -p "$out"
shift 4
cd "$(dirname "$reference")"
run() {
    local case=$1 path="$out/$1-$2"
    shift 2
    local -a flags=()
    for option in "$@"; do
        flags+=("--host-option=$option")
    done
    local timeout=3600
    if [[ $core == blackparrot && $case == coremark ]]; then
        # CoreMark can spend over ten minutes between traps on the BAR RTL model.
        timeout=7200
        flags+=(--host-option=--next-timeout-ms --host-option=2400000)
    fi
    "$root/tools/validate.py" --timeout "$timeout" --runtime "$root/build/zfase" --sim "$sim" \
        --reference "$reference" --case "$case" --evidence "$path" \
        --poll spin --skip-stage1-checks --host-session-only "${core_options[@]}" "${flags[@]}" \
        > "$path.console.log" 2>&1
}
core_options=(--link pcie)
if [[ $core == blackparrot ]]; then
    core_options+=(--no-dma-pages)
fi
if [[ $core == uart ]]; then
    core_options=(--link uart)
    run demo default
    exit
fi
cases=("$@")
if (( ${#cases[@]} == 0 )); then
    cases=(demo read_input coremark)
fi
read -r -a modes <<< "${A21_MODES:-default-count default-timing paired-count paired-timing}"
for case in "${cases[@]}"; do
    for mode in "${modes[@]}"; do
        path="$out/$case-$mode"
        flags=()
        if [[ $mode == paired-* ]]; then
            flags+=(--primitive-paired)
        elif [[ $mode == primitive-count && $core == boom ]]; then
            flags+=(--primitive)
        elif [[ $mode == primitive-* ]]; then
            echo "Legacy primitive mode is reserved for BOOM E3-4 counts" >&2
            exit 2
        fi
        case "$mode" in
            *-count)
                flags+=(--count-commands "$path/count.csv")
                ;;
            *-timing)
                flags+=(--wall-time "$path/wall.csv" --trace-syscalls "$path/syscalls.csv"
                        --trace-commands "$path/commands.csv")
                ;;
            paired-registers)
                flags+=(--check-registers)
                ;;
            *)
                echo "Unknown regression mode: $mode" >&2
                exit 2
                ;;
        esac
        run "$case" "$mode" "${flags[@]}"
    done
done
