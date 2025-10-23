#!/bin/bash

# Function to backup a directory to a timestamped folder
backup_directory() {
    local source_dir="$1"
    local dest_base="$2"
    
    # Check if source directory is provided
    if [ -z "$source_dir" ]; then
        echo "Usage: $0 <source_directory> [destination_base_directory]"
        echo "Example: $0 /home/user/documents /backups"
        exit 1
    fi
    
    # Set default destination if not provided
    if [ -z "$dest_base" ]; then
        dest_base="."
    fi
    
    # Validate source directory exists
    if [ ! -d "$source_dir" ]; then
        echo "Error: Source directory '$source_dir' does not exist."
        exit 1
    fi
    
    # Create destination base directory if it doesn't exist
    mkdir -p "$dest_base"
    
    # Generate timestamp
    timestamp=$(date +"%Y%m%d_%H%M%S")
    
    # Create destination directory with timestamp
    dest_dir="${dest_base}/backup_$(basename "$source_dir")_${timestamp}"
    
    # Perform the backup using rsync for efficiency
    echo "Backing up '$source_dir' to '$dest_dir'..."
    rsync -av --progress "$source_dir/" "$dest_dir/"
    
    if [ $? -eq 0 ]; then
        echo "Backup completed successfully: $dest_dir"
    else
        echo "Backup failed!"
        exit 1
    fi
}

# Call the function with command line arguments
backup_directory "$1" "$2"