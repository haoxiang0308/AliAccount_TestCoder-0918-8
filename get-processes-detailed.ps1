# PowerShell script to get detailed list of processes and save to a file with random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName()
$outputPath = Join-Path $PSScriptRoot "$randomName.txt"

# Get the detailed list of processes and export to the randomly named file
Get-Process | Select-Object Name, Id, CPU, WorkingSet, Path | Out-File -FilePath $outputPath

Write-Host "Detailed process list saved to: $outputPath"