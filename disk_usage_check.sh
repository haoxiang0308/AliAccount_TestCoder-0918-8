#!/bin/bash

# Function to check disk usage
check_disk_usage() {
    # Get the disk usage percentage (removing the % sign)
    usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')
    
    # Check if usage is greater than 80%
    if [ "$usage" -gt 80 ]; then
        echo "ALERT: Disk usage is at ${usage}%!"
        # You could add additional alerting mechanisms here (email, logging, etc.)
    else
        echo "Disk usage is at ${usage}% - within acceptable range."
    fi
}

# Call the function
check_disk_usage