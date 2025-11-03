function Get-SystemInfo {
    # Obtém informações do sistema
    $systemInfo = @{
        ComputerName = $env:COMPUTERNAME
        UserName = $env:USERNAME
        OS = (Get-CimInstance Win32_OperatingSystem).Caption
        OSVersion = (Get-CimInstance Win32_OperatingSystem).Version
        Architecture = (Get-CimInstance Win32_Processor).Architecture
        TotalPhysicalMemory = (Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory
        FreePhysicalMemory = (Get-CimInstance Win32_OperatingSystem).FreePhysicalMemory
        Processor = (Get-CimInstance Win32_Processor).Name
        LastBootTime = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
        LocalTime = (Get-Date)
    }

    # Converte para string formatada
    $infoString = "Informações do Sistema`n"
    $infoString += "=" * 30 + "`n"
    foreach ($key in $systemInfo.Keys) {
        $infoString += "$key : $($systemInfo[$key])`n"
    }

    # Gera um nome de arquivo aleatório
    $randomFileName = "SystemInfo_" + (Get-Date -Format "yyyyMMdd_HHmmss") + "_" + (Get-Random -Maximum 10000) + ".txt"
    
    # Salva as informações no arquivo
    $infoString | Out-File -FilePath $randomFileName -Encoding UTF8
    
    Write-Host "Informações do sistema salvas em: $randomFileName"
    
    # Retorna o caminho do arquivo
    return $randomFileName
}

# Exemplo de uso da função
# Get-SystemInfo