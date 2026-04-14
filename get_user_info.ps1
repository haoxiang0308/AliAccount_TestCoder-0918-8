# 获取当前用户信息
$userInfo = Get-LocalUser | Where-Object { $_.Name -eq $env:USERNAME }

# 如果没有找到，尝试使用其他方法获取用户信息
if (-not $userInfo) {
    $userInfo = [System.Security.Principal.WindowsIdentity]::GetCurrent()
}

# 构建用户信息输出
$output = @"
# 当前用户信息
# 生成时间：$(Get-Date -Format "yyyy-MM-dd HH:mm:ss")

用户名：$env:USERNAME
全名：$([System.Environment]::UserName)
计算机名：$env:COMPUTERNAME
用户域：$env:USERDOMAIN
主目录：$env:USERPROFILE
SID：$(([System.Security.Principal.WindowsIdentity]::GetCurrent()).User.Value)
"@

# 生成随机文件名
$randomName = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object {[char]$_})
$outputFile = "$randomName.ps1"

# 将用户信息保存到随机命名的文件中
$output | Out-File -FilePath $outputFile -Encoding UTF8

Write-Host "用户信息已保存到文件：$outputFile"
Write-Host "`n保存的内容："
Write-Host $output
