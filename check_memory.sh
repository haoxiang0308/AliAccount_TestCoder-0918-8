#!/bin/bash

# Script to check system memory usage and save to a random named file

# Get memory usage information
memory_info=$(free -h)

# Generate a random filename
random_filename=$(mktemp --suffix=.sh)

# Save memory information to the random named file
cat > "$random_filename" << EOF
# Memory usage information generated on $(date)
$memory_info

# Additional memory details:
# Total memory: $(free -h | awk 'NR==2{print $2}')
# Used memory: $(free -h | awk 'NR==2{print $3}')
# Free memory: $(free -h | awk 'NR==2{print $4}')
EOF

echo "Memory usage information saved to: $random_filename"
cat "$random_filename"