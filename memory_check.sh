#!/bin/bash

# Script to check system memory usage and save to a randomly named file

# Get memory usage information
echo "Checking system memory usage..."
memory_info=$(free -h)

# Create a random filename
random_filename="memory_usage_$(date +%s%N).txt"

# Save memory information to the random file
echo "$memory_info" > "$random_filename"

echo "Memory usage information saved to: $random_filename"
echo "Contents of the file:"
cat "$random_filename"