#!/bin/bash

# Function to create a backup of a directory with a timestamp
backup_directory() {
    local source_dir="$1"
    local backup_base_dir="${2:-./backups}"
    
    # Check if source directory is provided
    if [ -z "$source_dir" ]; then
        echo "Usage: $0 <source_directory> [backup_base_directory]"
        echo "Example: $0 /path/to/directory /path/to/backups"
        exit 1
    fi
    
    # Check if source directory exists
    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory '$source_dir' does not exist."
        exit 1
    fi
    
    # Create backup base directory if it doesn't exist
    mkdir -p "$backup_base_dir"
    
    # Generate timestamp in YYYY-MM-DD_HH-MM-SS format
    timestamp=$(date +"%Y-%m-%d_%H-%M-%S")
    
    # Create the backup directory name
    backup_dir_name="$(basename "$source_dir")_backup_$timestamp"
    backup_path="$backup_base_dir/$backup_dir_name"
    
    # Create the backup directory
    mkdir -p "$backup_path"
    
    echo "Backing up '$source_dir' to '$backup_path'..."
    
    # Perform the backup using rsync for efficiency
    if command -v rsync >/dev/null 2>&1; then
        rsync -av --progress "$source_dir/" "$backup_path/" 
    else
        # Fallback to cp if rsync is not available
        cp -r "$source_dir" "$backup_path/"
    fi
    
    echo "Backup completed successfully!"
    echo "Backup location: $backup_path"
}

# Call the function with command line arguments
backup_directory "$1" "$2"