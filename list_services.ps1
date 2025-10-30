# PowerShell script to list running services and save to a file with random name
$randomName = [System.IO.Path]::GetRandomFileName()
$fileName = $randomName + ".txt"
Get-Service | Where-Object {$_.Status -eq "Running"} | Out-File -FilePath $fileName
Write-Host "Running services saved to: $fileName"