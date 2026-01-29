# PowerShell скрипт для получения списка процессов и сохранения в файл со случайным именем

# Генерируем случайное имя файла с расширением .txt
$randomName = -join ((65..90) + (97..122) | Get-Random -Count 10 | ForEach-Object {[char]$_})
$fileName = "$randomName.txt"
$filePath = Join-Path -Path $env:TEMP -ChildPath $fileName

# Получаем список процессов и сохраняем в файл
Get-Process | Out-File -FilePath $filePath -Encoding utf8

Write-Host "Список процессов сохранен в файл: $filePath"
Write-Host "Имя файла: $fileName"
