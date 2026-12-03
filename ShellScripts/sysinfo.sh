#!/usr/bin/env bash
# Author: Ayush Singh (2601060140) - DeveloperPortfolio Capstone

NAME="Ayush Singh"
ROLL_NO="2601060140"
CURRENT_DATE=$(date)

CPU_MODEL=$(lscpu 2>/dev/null | awk -F: '/Model name/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')
CPU_CORES=$(nproc 2>/dev/null || lscpu 2>/dev/null | awk -F: '/^CPU\(s\):/ {gsub(/^[ \t]+/, "", $2); print $2; exit}')

MEM_TOTAL=$(free -h | awk '/^Mem:/ {print $2}')
MEM_USED=$(free -h | awk '/^Mem:/ {print $3}')

TOP_PROCS=$(ps -eo pid,comm,%cpu --sort=-%cpu | head -n 4)

echo "=========================================="
echo "Name: $NAME | Roll No: $ROLL_NO | Date: $CURRENT_DATE"
echo "=========================================="
echo "CPU Model : ${CPU_MODEL:-Unknown}"
echo "CPU Cores : ${CPU_CORES:-Unknown}"
echo "Memory    : Used $MEM_USED / Total $MEM_TOTAL"
echo ""
echo "Top 3 Processes by CPU Usage:"
echo "$TOP_PROCS"
echo "=========================================="
echo "Report generated successfully."
