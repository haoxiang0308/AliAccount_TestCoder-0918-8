# 获取当前用户信息
$userInfo = Get-LocalUser | Where-Object { $_.Name -eq $env:USERNAME }

# 生成随机文件名
$randomName = -join ((65..90) + (97..122) | Get-Random -Count 8 | ForEach-Object { [char]$_ })
$outputFile = "$randomName.ps1"

# 准备要保存的内容
$content = @"
# 用户信息报告
# 生成时间: $(Get-Date -Format "yyyy-MM-dd HH:mm:ss")

用户名: $($userInfo.Name)
全名: $($userInfo.FullName)
SID: $($userInfo.SID)
启用状态: $($userInfo.Enabled)
账户过期时间: $($userInfo.AccountExpires)
密码最后设置时间: $($userInfo.PasswordLastSet)
描述: $($userInfo.Description)
"@

# 将内容保存到随机命名的文件中
Set-Content -Path $outputFile -Value $content

Write-Host "用户信息已保存到文件: $outputFile"
Write-Host "`n文件内容:"
Get-Content $outputFile
