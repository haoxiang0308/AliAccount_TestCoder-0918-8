# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName() -replace '\..*', ''  # Remove extension part
$fileName = "processes_$randomName.txt"

# Get the list of processes and save to the file
Get-Process | Out-File -FilePath $fileName -Encoding UTF8

Write-Host "Process list saved to: $fileName"