#!/bin/bash

# Check disk usage and alert if over 80%
THRESHOLD=80

# Get the disk usage percentage (removing the % sign)
USAGE=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if usage is greater than threshold
if [ "$USAGE" -gt "$THRESHOLD" ]; then
    echo "ALERT: Disk usage is ${USAGE}% which is above the ${THRESHOLD}% threshold!"
    # Optionally, you could send an email or log this to a file
    # For example: echo "$(date): Disk usage is ${USAGE}%" >> /var/log/disk_usage.log
else
    echo "Disk usage is ${USAGE}%, which is within acceptable limits."
fi