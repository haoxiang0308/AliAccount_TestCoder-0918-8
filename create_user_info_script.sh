#!/bin/bash

# Script to create a PowerShell script that gets current user information
# and save it to a randomly named .ps1 file

# Get current user information using bash commands
current_user=$(whoami)
current_uid=$(id -u)
current_gid=$(id -g)
current_home=$(eval echo ~$current_user)
current_shell=$(getent passwd $current_user | cut -d: -f7)
hostname=$(hostname)
current_date=$(date)

# Create PowerShell script content
powershell_script_content="# PowerShell script to get current user information
# Note: This is a simulated script as we're on a Linux system

Write-Host \"User Information:\"
Write-Host \"------------------\"
Write-Host \"Username: $current_user\"
Write-Host \"User ID: $current_uid\"
Write-Host \"Group ID: $current_gid\"
Write-Host \"Home Directory: $current_home\"
Write-Host \"Default Shell: $current_shell\"
Write-Host \"Hostname: $hostname\"
Write-Host \"Current Date: $current_date\"

# Create a random filename
\$randomName = \"UserInfo_\" + (Get-Date -Format \"yyyyMMdd_HHmmss\") + \"_\" + (Get-Random -Maximum 10000) + \".txt\"
Write-Host \"Saving user info to: \$randomName\"

# Save user info to the randomly named file
\$output = @\"
User Information:
------------------
Username: $current_user
User ID: $current_uid
Group ID: $current_gid
Home Directory: $current_home
Default Shell: $current_shell
Hostname: $hostname
Current Date: $current_date
\"@

\$output | Out-File -FilePath \$randomName -Encoding UTF8

Write-Host \"User information saved to \$randomName\"
"

# Generate a random filename with .ps1 extension
random_filename="user_info_$(date +%s)_$((RANDOM % 10000)).ps1"

# Write the PowerShell script content to the randomly named file
echo "$powershell_script_content" > "$random_filename"

echo "PowerShell script created: $random_filename"
echo "Script content:"
echo "$powershell_script_content"