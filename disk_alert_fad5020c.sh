#!/bin/bash

# Check disk usage and alert if over 80%

# Get the disk usage percentage (only the number)
usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than 80
if [ "$usage" -gt 80 ]; then
    echo "ALERT: Disk usage is ${usage}% - exceeds 80% threshold!"
    exit 1
else
    echo "Disk usage is ${usage}% - within acceptable limits."
    exit 0
fi