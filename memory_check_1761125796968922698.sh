#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="

# Display memory information using free command
free -h

echo ""
echo "Detailed Memory Information:"
echo "----------------------------"

# Alternative way to check memory usage
cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached"

echo ""
echo "Memory Usage Percentage:"
echo "------------------------"

# Calculate and display memory usage percentage
total_mem=$(free | grep Mem | awk '{print $2}')
used_mem=$(free | grep Mem | awk '{print $3}')
mem_percentage=$((used_mem * 100 / total_mem))
echo "Memory Usage: $mem_percentage%"

echo ""
echo "Swap Information:"
echo "-----------------"
swapon --show

echo ""
echo "Script executed on: $(date)"
