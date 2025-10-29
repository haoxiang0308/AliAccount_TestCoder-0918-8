#!/bin/bash

# Script to check disk usage and alert if over 80%

# Get the disk usage percentage (removing the % symbol)
disk_usage=$(df -h / | awk 'NR==2 {print $5}' | sed 's/%//')

# Check if disk usage is greater than 80%
if [ "$disk_usage" -gt 80 ]; then
    echo "ALERT: Disk usage is at ${disk_usage}%!"
    echo "Please free up some disk space."
    # Optionally, you could send an email or notification here
else
    echo "Disk usage is at ${disk_usage}%, which is within acceptable limits."
fi

exit 0
