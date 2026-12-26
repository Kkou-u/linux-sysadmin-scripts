#!/usr/bin/env bash
# Compress a folder and keep only the newest copies.
# Usage: backup.sh <source_dir> <backup_dir> [copies_to_keep]
set -euo pipefail

if [[ $# -lt 2 ]]; then
    echo "usage: $0 <source_dir> <backup_dir> [copies_to_keep]" >&2
    exit 2
fi

source_dir="${1%/}"
backup_dir="$2"
keep="${3:-7}"

[[ -d "$source_dir" ]] || { echo "not a directory: $source_dir" >&2; exit 1; }
[[ "$keep" =~ ^[1-9][0-9]*$ ]] || { echo "copies_to_keep must be 1 or more" >&2; exit 2; }
mkdir -p "$backup_dir"

name="$(basename "$source_dir")"
archive="$backup_dir/$name-$(date +%Y%m%d-%H%M%S).tar.gz"

tar -czf "$archive" -C "$(dirname "$source_dir")" "$name"
tar -tzf "$archive" > /dev/null   # make sure the archive can be read
echo "created $archive"

# Names contain the timestamp, so sorting by name sorts by age.
find "$backup_dir" -maxdepth 1 -name "$name-????????-??????.tar.gz" |
    sort -r |
    tail -n "+$((keep + 1))" |
    while IFS= read -r old; do
        rm -- "$old"
        echo "removed $old"
    done
