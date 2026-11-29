#!/bin/bash
# Author: Avanshika Yadav
# System Information Report - macOS
echo "======================================"
echo "System Information Report"
echo "Name: Avanshika Yadav"
echo "Roll Number: 2601010044"
echo "Date: $(date)"
echo "======================================"

echo ""
echo "CPU Information:"
echo "CPU Model: $(sysctl -n machdep.cpu.brand_string)"

echo "CPU Cores: $(sysctl -n hw.ncpu)"

echo ""
echo "Memory Information:"
TOTAL_MEM=$(sysctl -n hw.memsize)
TOTAL_GB=$(awk -v m="$TOTAL_MEM" 'BEGIN {printf "%.2f GB", m/1024/1024/1024}')
echo "Total Memory: $TOTAL_GB"

top -l 1 -n 0 | grep PhysMem

echo ""
echo "Top 3 Processes by CPU:"

ps -Ao pid,comm,%cpu | sort -k3 -nr | head -4
echo ""
echo "Report generated successfully."
