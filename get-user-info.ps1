# PowerShell script to get current user information
# Get the current user details
$currentUserInfo = Get-ComputerInfo | Select-Object WindowsProductName, WindowsVersion, CurrentTimeZone, BootUpTime
$currentUserName = $env:USERNAME
$currentUserSID = (Get-CimInstance -ClassName Win32_UserAccount -Filter "Name='$currentUserName'").SID

# Create a user info object
$userInfo = @{
    UserName = $currentUserName
    UserSID = $currentUserSID
    ComputerName = $env:COMPUTERNAME
    OSInfo = $currentUserInfo.WindowsProductName
    OSVersion = $currentUserInfo.WindowsVersion
    CurrentDirectory = Get-Location
    UserDomain = $env:USERDOMAIN
}

# Display the user information
Write-Host "Current User Information:" -ForegroundColor Green
Write-Output $userInfo

# Optionally save to a file
$outputPath = "UserInfo_$(Get-Date -Format 'yyyyMMdd_HHmmss').txt"
$userInfo | Out-File -FilePath $outputPath
Write-Host "User information saved to: $outputPath" -ForegroundColor Yellow