# PowerShell script to get current user information
$userInfo = Get-ComputerInfo
$currentUserName = $env:USERNAME
$userDomain = $env:USERDOMAIN
$fullName = (Get-WmiObject -Class Win32_UserAccount -Filter "Name='$currentUserName'").FullName

Write-Host "User Information:"
Write-Host "------------------"
Write-Host "Username: $currentUserName"
Write-Host "Domain: $userDomain"
Write-Host "Full Name: $fullName"
Write-Host "Computer Name: $($userInfo.WindowsProductName)"
Write-Host "OS Version: $($userInfo.WindowsVersion)"

# Create a random filename
$randomName = "UserInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000) + ".txt"
Write-Host "Saving user info to: $randomName"

# Save user info to the randomly named file
$output = @"
User Information:
------------------
Username: $currentUserName
Domain: $userDomain
Full Name: $fullName
Computer Name: $($userInfo.WindowsProductName)
OS Version: $($userInfo.WindowsVersion)
"@ 

$output | Out-File -FilePath $randomName -Encoding UTF8

Write-Host "User information saved to $randomName"