#!/bin/bash

# Function to check disk usage
check_disk_usage() {
    # Get the disk usage percentage (removing the % symbol)
    usage=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    echo "Current disk usage: ${usage}%"
    
    # Check if usage is over 80%
    if [ "$usage" -gt 80 ]; then
        echo "ALERT: Disk usage is ${usage}% which is over the 80% threshold!"
        # You could add additional alert mechanisms here (email, logging, etc.)
        return 1
    else
        echo "Disk usage is OK: ${usage}%"
        return 0
    fi
}

# Run the check
check_disk_usage