# PowerShell script to get list of processes and save to a file with random name

# Generate a random filename
$randomName = [System.IO.Path]::GetRandomFileName()
$fileName = "$randomName.txt"

# Get the list of processes and export to the randomly named file with more detailed format
Get-Process | Format-Table Name, Id, CPU, WorkingSet, Path -AutoSize | Out-File -FilePath $fileName

Write-Output "Detailed process list saved to $fileName"