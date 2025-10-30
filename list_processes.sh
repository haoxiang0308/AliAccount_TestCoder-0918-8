#!/bin/bash
# Script to list running processes (similar to services in a container environment)
# and save to a file with a random name

# Generate a random filename
random_name=$(cat /dev/urandom | tr -dc 'a-zA-Z0-9' | fold -w 16 | head -n 1)
filename="${random_name}.txt"

# List running processes and save to the random filename
ps aux | grep -v grep > "$filename"

echo "Running processes saved to: $filename"
ls -la "$filename"