#!/bin/bash

# Create a memory checking script with a random name
random_name="memory_check_$(date +%s).sh"

# Write the memory checking script to the randomly named file
cat > "$random_name" << 'EOF'
#!/bin/bash

# Script to check system memory usage
echo "Memory Usage Information:"
echo "========================="
free -h
echo ""
echo "Detailed Memory Information:"
echo "----------------------------"
cat /proc/meminfo
EOF

echo "Memory checking script saved to: $random_name"
chmod +x "$random_name"