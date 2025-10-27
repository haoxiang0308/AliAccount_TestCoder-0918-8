# This script demonstrates how the user info script would work when executed in PowerShell

Write-Host "This is a demonstration of how the PowerShell script would work:"
Write-Host ""
Write-Host "When you run the get-user-info.ps1 script in PowerShell, it will:"
Write-Host "1. Gather current user information from environment variables"
Write-Host "2. Create a randomly named .ps1 file (e.g., user_info_12345.ps1)"
Write-Host "3. Save the user information to that file in PowerShell format"
Write-Host "4. Display the name of the created file and user details"
Write-Host ""
Write-Host "The generated file would contain PowerShell code that defines a hashtable with user information."
Write-Host ""
Write-Host "To run the actual script, you would need PowerShell installed and execute:"
Write-Host "powershell -File get-user-info.ps1"