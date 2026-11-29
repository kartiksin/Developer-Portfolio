#!/usr/bin/env bash
# Author: Kartik Singh | Roll No: 2601730395
# Purpose: Print a concise system information report.

set -o pipefail

echo "=================================================="
echo " SYSTEM INFORMATION REPORT"
echo " Name: Kartik Singh"
echo " Roll No: 2601730395"
echo " Date: $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "=================================================="

echo
echo "CPU INFORMATION:"
if command -v lscpu >/dev/null 2>&1; then
    lscpu | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print "Model: " $2; found=1}
                  /^CPU\(s\)/ {gsub(/^[ \t]+/, "", $2); print "Logical CPUs: " $2}
                  END {if (!found) print "CPU model: unavailable"}'
else
    echo "lscpu is not installed."
fi

echo
echo "MEMORY INFORMATION:"
if command -v free >/dev/null 2>&1; then
    free -h | awk 'NR==2 {print "Total memory: " $2 "\nUsed memory: " $3 "\nAvailable memory: " $7}'
else
    echo "free command is not available."
fi

echo
echo "TOP 3 PROCESSES BY CPU USAGE:"
ps -eo pid,comm,%cpu --sort=-%cpu | head -4

echo
echo "Report generated successfully."
