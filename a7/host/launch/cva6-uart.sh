#!/usr/bin/env bash
set -euo pipefail
root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
zfase=${ZFASE:-"$root/build/zfase"}
exec "$zfase" --uart "${ZFASE_UART:?Set ZFASE_UART to the serial device}" "$@"
