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
        dest_base="./backups"
    fi
    
    # Create destination directory if it doesn't exist
    mkdir -p "$dest_base"
    
    # Generate timestamp for the backup folder
    timestamp=$(date +"%Y%m%d_%H%M%S")
    backup_dir="${dest_base}/backup_${timestamp}"
    
    # Create the backup directory
    mkdir -p "$backup_dir"
    
    # Perform the backup using rsync for efficiency
    if command -v rsync >/dev/null 2>&1; then
        echo "Creating backup of '$source_dir' to '$backup_dir'..."
        rsync -av --exclude='backup_script.sh' "$source_dir/" "$backup_dir/"
    else
        # Fallback to cp if rsync is not available
        echo "Creating backup of '$source_dir' to '$backup_dir'..."
        cp -r "$source_dir" "$backup_dir/"
    fi
    
    echo "Backup completed: $backup_dir"
}

# Call the function with provided arguments
backup_directory "$1" "$2"