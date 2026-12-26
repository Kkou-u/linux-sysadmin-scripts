#!/usr/bin/env bash
# One screen summary of a server: uptime, load, memory, disks, busiest processes.
set -euo pipefail

echo "Host:   $(hostname)"
echo "Kernel: $(uname -r)"
echo "Uptime: $(uptime -p)"
echo "Load:   $(cut -d' ' -f1-3 /proc/loadavg)"

echo
echo "Memory"
free -h

echo
echo "Disks"
df -h -x tmpfs -x devtmpfs

echo
echo "Top processes by memory"
ps -eo pid,comm,%mem,%cpu --sort=-%mem | head -n 6
