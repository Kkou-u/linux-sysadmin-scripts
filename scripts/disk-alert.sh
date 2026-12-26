#!/usr/bin/env bash
# Warn about filesystems above a usage limit. Exit code 1 if any is found.
# Usage: disk-alert.sh [limit_percent]
set -euo pipefail

limit="${1:-85}"
[[ "$limit" =~ ^[0-9]+$ ]] || { echo "limit must be a number" >&2; exit 2; }

# DF_COMMAND lets the tests supply fixed output.
${DF_COMMAND:-df -P -x tmpfs -x devtmpfs} | awk -v limit="$limit" '
    NR > 1 {
        used = $5
        sub("%", "", used)
        if (used + 0 > limit) {
            printf "WARNING %s is %s%% full\n", $6, used
            found = 1
        }
    }
    END { exit found }
'
