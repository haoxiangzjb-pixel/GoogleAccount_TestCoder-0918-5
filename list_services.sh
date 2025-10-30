#!/bin/bash
# Script to list running services and save to a file with random name

# Get running services (using systemctl on systemd-based systems)
if command -v systemctl >/dev/null 2>&1; then
    # List running services
    services=$(systemctl list-units --type=service --state=running --no-pager 2>/dev/null)
    if [ -z "$services" ]; then
        services="No running services found or systemctl not available in this environment"
    fi
elif command -v service >/dev/null 2>&1; then
    # Alternative method for systems using traditional init
    services=$(service --status-all 2>/dev/null | grep running)
    if [ -z "$services" ]; then
        services="No running services found or service command not available in this environment"
    fi
else
    services="No recognized service manager found in this environment"
fi

# Generate a random filename
random_name=$(mktemp --suffix=.txt)
filename=$(basename "$random_name")

# Save services to the random-named file
echo "$services" > "$random_name"

echo "Running services saved to: $filename (full path: $random_name)"