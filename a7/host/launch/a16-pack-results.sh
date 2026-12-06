#!/usr/bin/env bash
set -euo pipefail
if (( $# != 2 )); then
    echo "Usage: a16-pack-results.sh RESULTS ARCHIVE.tar.gz" >&2
    exit 2
fi
results=$(realpath "$1")
archive=$(realpath -m "$2")
[[ ! -e $archive ]]
[[ $archive != "$results/"* ]]
(
    cd "$results"
    find . -type f ! -name SHA256SUMS -print0 | sort -z | xargs -0 sha256sum > SHA256SUMS
)
tar -C "$results" -czf "$archive" .
sha256sum "$archive" > "$archive.sha256"
