# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$userInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CsUserName, CsDomain
$currentDate = Get-Date -Format "yyyyMMdd-HHmmss"
$randomNumber = Get-Random -Maximum 10000
$randomFileName = "user_info_$currentDate`_$randomNumber.ps1"

# Create content for the new file
$fileContent = @"
# User Information Script - Generated on $(Get-Date)
# Windows Product: $($userInfo.WindowsProductName)
# Windows Version: $($userInfo.WindowsVersion)
# Username: $($userInfo.CsUserName)
# Domain: $($userInfo.CsDomain)

Write-Host "User Information:"
Write-Host "Windows Product: $($userInfo.WindowsProductName)"
Write-Host "Windows Version: $($userInfo.WindowsVersion)"
Write-Host "Username: $($userInfo.CsUserName)"
Write-Host "Domain: $($userInfo.CsDomain)"
"@

# Write the content to the randomly named file
$fileContent | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "User information saved to: $randomFileName"