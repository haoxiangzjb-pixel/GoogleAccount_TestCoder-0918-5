#!/bin/bash

# Function to create a backup of a file with a random name
create_backup() {
    local source_file="$1"
    
    # Check if source file is provided
    if [ -z "$source_file" ]; then
        echo "Usage: $0 <source_file>"
        exit 1
    fi
    
    # Check if source file exists
    if [ ! -f "$source_file" ]; then
        echo "Error: File '$source_file' does not exist."
        exit 1
    fi
    
    # Generate a random name for the backup
    local random_name=$(mktemp --suffix=.bak)
    local backup_name=$(basename "$random_name")
    
    # Remove the temporary file and create our backup with the random name
    rm "$random_name"
    
    # Create the backup
    cp "$source_file" "$backup_name"
    
    echo "Backup created: $backup_name"
}

# Call the function with the provided argument
create_backup "$1"