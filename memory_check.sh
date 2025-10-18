#!/bin/bash

# Script to check system memory usage and save to a randomly named file

# Get memory information
memory_info=$(free -h)

# Create a random filename
random_name="memory_usage_$(date +%s%N).txt"

# Save memory information to the random file
echo "Memory usage report - $(date)" > "$random_name"
echo "" >> "$random_name"
echo "$memory_info" >> "$random_name"

echo "Memory usage information saved to: $random_name"
cat "$random_name"