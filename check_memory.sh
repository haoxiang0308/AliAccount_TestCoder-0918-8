#!/bin/bash

# Generate a random filename with .sh extension
random_filename=$(mktemp --suffix=.sh)

# Create the memory check script content
cat > "$random_filename" << 'EOF'
#!/bin/bash

# Function to check memory usage
check_memory_usage() {
    echo "Memory Usage Information:"
    echo "------------------------"
    
    # Get memory information using free command
    free -h
    
    echo ""
    echo "Detailed Memory Information:"
    echo "----------------------------"
    
    # Get more detailed memory information
    cat /proc/meminfo | grep -E "MemTotal|MemFree|MemAvailable|Buffers|Cached|SwapTotal|SwapFree"
    
    echo ""
    echo "Memory Usage Percentage:"
    echo "------------------------"
    
    # Calculate and display memory usage percentage
    total_mem=$(free | awk 'NR==2{print $2}')
    used_mem=$(free | awk 'NR==2{print $3}')
    mem_percentage=$(awk "BEGIN {printf \"%.2f\", ($used_mem/$total_mem) * 100}")
    
    echo "Total Memory: $(free -h | awk 'NR==2{print $2}')"
    echo "Used Memory: $(free -h | awk 'NR==2{print $3}')"
    echo "Free Memory: $(free -h | awk 'NR==2{print $4}')"
    echo "Memory Usage: ${mem_percentage}%"
    
    # Check if memory usage is high
    if (( $(echo "$mem_percentage > 80" | bc -l) )); then
        echo "WARNING: Memory usage is high!"
    elif (( $(echo "$mem_percentage > 60" | bc -l) )); then
        echo "INFO: Memory usage is moderate."
    else
        echo "INFO: Memory usage is normal."
    fi
}

# Call the function
check_memory_usage
EOF

# Make the random file executable
chmod +x "$random_filename"

echo "Memory check script has been saved to: $random_filename"
echo "You can run it with: bash $random_filename"