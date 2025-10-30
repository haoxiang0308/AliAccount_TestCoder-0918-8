#!/bin/bash

# Simulate Terraform output by using the default IP from the variable
PUBLIC_IP="203.0.113.1"

# Save the public IP to a file with a random name
RANDOM_FILENAME="public_ip_$(date +%s%N).txt"
echo "$PUBLIC_IP" > "$RANDOM_FILENAME"

echo "Public IP saved to file: $RANDOM_FILENAME"
cat "$RANDOM_FILENAME"