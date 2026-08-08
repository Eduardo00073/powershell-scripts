# =====================================================================
# MONITORAMENTO DE SISTEMA POWERSHELL
# =====================================================================

function Get-Status {
    $cpu = (Get-CimInstance Win32_Processor | Measure-Object LoadPercentage -Average).Average
    $os  = Get-CimInstance Win32_OperatingSystem
    $ram = [math]::Round($os.TotalVisibleMemorySize/1MB,1)
    $liv = [math]::Round($os.FreePhysicalMemory/1MB,1)
    $uso = $ram - $liv
    $pct = [math]::Round($uso/$ram*100,1)
    $d   = Get-PSDrive -Name C
    $dT  = [math]::Round(($d.Used+$d.Free)/1GB,1)
    $dU  = [math]::Round($d.Used/1GB,1)
    $dP  = [math]::Round($d.Used/($d.Used+$d.Free)*100,1)
    $boot = (Get-CimInstance Win32_OperatingSystem).LastBootUpTime
    $up  = New-TimeSpan -Start $boot -End (Get-Date)
    return [PSCustomObject]@{
        CPU=$cpu; RAM_Total=$ram; RAM_Uso=$uso; RAM_Pct=$pct;
        Disco_Total=$dT; Disco_Uso=$dU; Disco_Pct=$dP;
        Uptime="{0}d {1}h {2}m" -f $up.Days,$up.Hours,$up.Minutes
    }
}

function Barra([int]$p, [int]$l=20) {
    $f = [math]::Round($p/100*$l)
    $cor = if($p-ge90){"Red"}elseif($p-ge70){"Yellow"}else{"Green"}
    $b = ("#"*$f).PadRight($l,".")
    Write-Host "[$b] $p%" -ForegroundColor $cor
}

Clear-Host
$s = Get-Status
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Monitor de Sistema PowerShell" -ForegroundColor Cyan
Write-Host "========================================" -ForegroundColor Cyan
Write-Host "  Data:   $(Get-Date -Format 'dd/MM/yyyy HH:mm:ss')"
Write-Host "  Uptime: $($s.Uptime)"
Write-Host ""
Write-Host "CPU: " -NoNewline; Barra -p ([int]$s.CPU)
Write-Host "RAM: " -NoNewline; Barra -p ([int]$s.RAM_Pct)
Write-Host "     $($s.RAM_Uso) GB / $($s.RAM_Total) GB"
Write-Host "HDD: " -NoNewline; Barra -p ([int]$s.Disco_Pct)
Write-Host "     $($s.Disco_Uso) GB / $($s.Disco_Total) GB"
Write-Host ""
Write-Host "Top 5 Processos por Memoria:" -ForegroundColor Cyan
Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 | ForEach-Object {
    Write-Host ("  {0,-25} {1,8} MB" -f $_.Name, [math]::Round($_.WorkingSet64/1MB,1))
}
Write-Host ""
Write-Host "Monitoramento concluido." -ForegroundColor Green