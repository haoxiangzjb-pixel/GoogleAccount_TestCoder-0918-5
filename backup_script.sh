#!/bin/bash

# Script to create a backup of a file with a random name

if [ $# -ne 1 ]; then
    echo "Usage: $0 <file_to_backup>"
    exit 1
fi

file_to_backup="$1"

# Check if the file exists
if [ ! -f "$file_to_backup" ]; then
    echo "Error: File '$file_to_backup' does not exist."
    exit 1
fi

# Generate a random name for the backup
backup_file=$(mktemp --suffix=.backup)

# Copy the original file to the backup file with random name
cp "$file_to_backup" "$backup_file"

echo "Backup created: $backup_file"