#!/bin/bash

# Script to check system memory usage and save to a randomly named file

# Function to generate a random filename
generate_random_filename() {
    local prefix="memory_report_"
    local suffix=".txt"
    local random_part=$(openssl rand -hex 8)
    echo "${prefix}${random_part}${suffix}"
}

# Get memory information
get_memory_info() {
    echo "Memory Usage Report - $(date)"
    echo "================================"
    free -h
    echo ""
    echo "Detailed Memory Information:"
    cat /proc/meminfo | grep -E "(MemTotal|MemFree|MemAvailable|Buffers|Cached)"
    echo ""
    echo "Top 10 Memory-Consuming Processes:"
    ps aux --sort=-%mem | head -11
}

# Generate random filename
random_filename=$(generate_random_filename)

# Save memory information to the randomly named file
get_memory_info > "$random_filename"

echo "Memory usage information saved to: $random_filename"