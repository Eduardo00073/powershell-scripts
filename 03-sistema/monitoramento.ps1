# Monitoramento do Sistema

Write-Host "========================================="
Write-Host "     RELATÓRIO DO SISTEMA"
Write-Host "========================================="

# Informações do computador
$os = Get-CimInstance Win32_OperatingSystem
Write-Host "
[SO] $($os.Caption) $($os.Version)"
Write-Host "[Nome] $($os.CSName)"

# CPU
$cpu = Get-CimInstance Win32_Processor
Write-Host "
--- CPU ---"
Write-Host "Processador: $($cpu.Name)"
Write-Host "Núcleos: $($cpu.NumberOfCores) | Threads: $($cpu.NumberOfLogicalProcessors)"
Write-Host "Uso atual: $($cpu.LoadPercentage)%"

# Memória RAM
Write-Host "
--- MEMÓRIA RAM ---"
$totalRAM = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
$freeRAM = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
$usedRAM = $totalRAM - $freeRAM
Write-Host "Total: $totalRAM GB"
Write-Host "Em uso: $usedRAM GB ($([math]::Round($usedRAM/$totalRAM*100, 1))%)"
Write-Host "Livre: $freeRAM GB"

# Discos
Write-Host "
--- DISCOS ---"
Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" | ForEach-Object {
    $total = [math]::Round($_.Size / 1GB, 2)
    $free = [math]::Round($_.FreeSpace / 1GB, 2)
    $used = $total - $free
    $pct = [math]::Round($used / $total * 100, 1)
    Write-Host "[$($_.DeviceID)] Total: $total GB | Usado: $used GB ($pct%) | Livre: $free GB"
}

# Uptime
$uptime = (Get-Date) - $os.LastBootUpTime
Write-Host "
--- UPTIME ---"
Write-Host "Ligado há: $($uptime.Days) dias, $($uptime.Hours) horas, $($uptime.Minutes) minutos"

Write-Host "
========================================="
