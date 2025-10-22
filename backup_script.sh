#!/bin/bash

# Script to create a backup of a file with a random name

if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

file_to_backup="$1"

if [ ! -f "$file_to_backup" ]; then
    echo "Error: File '$file_to_backup' does not exist."
    exit 1
fi

# Generate a random filename for the backup
backup_name=$(uuidgen 2>/dev/null || date +%s%N)
backup_path="/workspace/${backup_name}"

# Create the backup
cp "$file_to_backup" "$backup_path"

echo "Backup created: $backup_path"