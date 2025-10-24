#!/bin/bash

# Script to create a backup of a file with a random name
# Usage: ./backup_script.sh <source_file>

if [ $# -ne 1 ]; then
    echo "Usage: $0 <source_file>"
    exit 1
fi

SOURCE_FILE="$1"

if [ ! -f "$SOURCE_FILE" ]; then
    echo "Error: File '$SOURCE_FILE' does not exist."
    exit 1
fi

# Generate a random filename for the backup
BACKUP_FILE=$(mktemp --suffix=.bak)

# Copy the source file to the backup file
cp "$SOURCE_FILE" "$BACKUP_FILE"

echo "Backup created: $BACKUP_FILE"