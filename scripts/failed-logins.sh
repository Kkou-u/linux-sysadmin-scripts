#!/usr/bin/env bash
# Count failed SSH logins per source address.
# Usage: failed-logins.sh [log_file]
set -euo pipefail

log="${1:-/var/log/auth.log}"
[[ -r "$log" ]] || { echo "cannot read $log" >&2; exit 1; }

# grep exits with 1 when nothing matches, which is not an error here.
{ grep 'Failed password' "$log" || true; } |
    sed -E 's/.* from ([0-9a-fA-F.:]+) port .*/\1/' |
    sort |
    uniq -c |
    sort -rn |
    awk '{ print $1 " attempts from " $2 }'
