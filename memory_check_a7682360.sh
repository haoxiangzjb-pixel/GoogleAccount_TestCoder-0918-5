#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Report - $(date)"
    echo "================================"
    
    # Display memory information using free command
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "------------------------------"
    
    # Display more detailed memory info from /proc/meminfo
    echo "Total Memory: $(grep MemTotal /proc/meminfo | awk '{print $2/1024/1024 " GB"}')"
    echo "Available Memory: $(grep MemAvailable /proc/meminfo | awk '{print $2/1024/1024 " GB"}')"
    echo "Used Memory: $(free | awk 'NR==2{printf "%.2f%%", $3*100/$2}')"
    
    echo ""
    echo "Top 5 Memory-Consuming Processes:"
    echo "---------------------------------"
    ps aux --sort=-%mem | head -6
}

# Call the function
check_memory_usage
