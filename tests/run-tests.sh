#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."

check() {
    if [[ "$1" == "$2" ]]; then
        echo "PASS  $3"
    else
        printf 'FAIL  %s\nexpected: %s\ngot:      %s\n' "$3" "$1" "$2"
        exit 1
    fi
}

got="$(bash scripts/failed-logins.sh sample_data/auth.log)"
check $'3 attempts from 203.0.113.7\n1 attempts from 198.51.100.23' "$got" "failed logins are counted per address"

tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT

printf 'Filesystem 1024-blocks Used Available Capacity Mounted\n/dev/a 100 90 10 90%% /data\n/dev/b 100 10 90 10%% /home\n' > "$tmp/df.txt"
status=0
got="$(DF_COMMAND="cat $tmp/df.txt" bash scripts/disk-alert.sh 85)" || status=$?
check "WARNING /data is 90% full" "$got" "full disks are reported"
check 1 "$status" "exit code is 1 when a disk is full"

mkdir -p "$tmp/site" "$tmp/backups"
echo hello > "$tmp/site/index.html"
touch "$tmp/backups/site-20200101-000000.tar.gz" "$tmp/backups/site-20200102-000000.tar.gz"
bash scripts/backup.sh "$tmp/site" "$tmp/backups" 2 > /dev/null
check 2 "$(find "$tmp/backups" -type f | wc -l | tr -d ' ')" "only the newest copies are kept"
check 0 "$(find "$tmp/backups" -name 'site-20200101-*' | wc -l | tr -d ' ')" "the oldest copy is removed"
