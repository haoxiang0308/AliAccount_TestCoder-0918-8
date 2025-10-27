# PowerShell script to get current user information and save to a randomly named .ps1 file

# Get current user information
$currentUserInfo = @{
    UserName = $env:USERNAME
    UserDomain = $env:USERDOMAIN
    ComputerName = $env:COMPUTERNAME
    UserSID = (Get-WmiObject Win32_UserAccount | Where-Object {$_.Name -eq $env:USERNAME}).SID
    HomeDirectory = $env:HOMEDRIVE + $env:HOMEPATH
    UserProfile = $env:USERPROFILE
    CurrentDateTime = Get-Date
}

# Convert user info to PowerShell hashtable format
$userInfoString = "`$userInfo = @{`n"
$userInfoString += "    UserName = '$($currentUserInfo.UserName)`"`n"
$userInfoString += "    UserDomain = '$($currentUserInfo.UserDomain)`"`n"
$userInfoString += "    ComputerName = '$($currentUserInfo.ComputerName)`"`n"
$userInfoString += "    UserSID = '$($currentUserInfo.UserSID)`"`n"
$userInfoString += "    HomeDirectory = '$($currentUserInfo.HomeDirectory)`"`n"
$userInfoString += "    UserProfile = '$($currentUserInfo.UserProfile)`"`n"
$userInfoString += "    CurrentDateTime = '$($currentUserInfo.CurrentDateTime)`"`n"
$userInfoString += "}`n"

# Generate a random filename
$randomFileName = "user_info_" + (Get-Random -Maximum 99999) + ".ps1"

# Save the user information to the randomly named file
$userInfoString | Out-File -FilePath $randomFileName -Encoding UTF8

Write-Host "Current user information has been saved to: $randomFileName"
Write-Host "User: $($currentUserInfo.UserDomain)\$($currentUserInfo.UserName)"
Write-Host "Computer: $($currentUserInfo.ComputerName)"