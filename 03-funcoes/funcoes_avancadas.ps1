# =====================================================================
# FUNÇÕES AVANÇADAS NO POWERSHELL
# =====================================================================

function Get-Saudacao {
    param([string]$Nome="Mundo", [string]$Saudacao="Olá")
    return "$Saudacao, $Nome! Bem-vindo ao PowerShell."
}

Write-Host (Get-Saudacao -Nome "Eduardo" -Saudacao "Bom dia")
Write-Host (Get-Saudacao)

function Invoke-RelatorioDisco {
    [CmdletBinding()]
    param(
        [string]$Caminho = "C:",
        [ValidateRange(1,100)][int]$AlertaPercentual = 80,
        [switch]$Detalhado
    )
    $disco = Get-PSDrive -Name ($Caminho -replace ":","") -ErrorAction SilentlyContinue
    if (-not $disco) { Write-Error "Drive '$Caminho' não encontrado."; return }
    $total  = [math]::Round(($disco.Used + $disco.Free) / 1GB, 2)
    $usado  = [math]::Round($disco.Used / 1GB, 2)
    $livre  = [math]::Round($disco.Free / 1GB, 2)
    $pct    = if ($total -gt 0) { [math]::Round(($disco.Used / ($disco.Used + $disco.Free)) * 100, 1) } else { 0 }
    $status = if ($pct -ge $AlertaPercentual) { "ATENCAO" } else { "OK" }
    $cor    = if ($pct -ge $AlertaPercentual) { "Red" } else { "Green" }
    if ($Detalhado) {
        Write-Host "=== Disco $Caminho ===" -ForegroundColor Cyan
        Write-Host "Total:  $total GB"
        Write-Host "Usado:  $usado GB ($pct%)"
        Write-Host "Livre:  $livre GB"
        Write-Host "Status: $status" -ForegroundColor $cor
    }
    return [PSCustomObject]@{Drive=$Caminho;TotalGB=$total;UsadoGB=$usado;LivreGB=$livre;Pct=$pct;Status=$status}
}

Write-Host ""
Write-Host "=== Análise de Disco ===" -ForegroundColor Cyan
Invoke-RelatorioDisco -Caminho "C:" -Detalhado

function Test-Porta {
    param([string]$Host="localhost", [int]$Porta=80, [int]$Timeout=1000)
    try {
        $tcp = New-Object System.Net.Sockets.TcpClient
        $ok  = $tcp.ConnectAsync($Host, $Porta).Wait($Timeout)
        $tcp.Dispose()
        return [PSCustomObject]@{Host=$Host;Porta=$Porta;Status=if($ok){"Aberta"}else{"Fechada"}}
    } catch {
        return [PSCustomObject]@{Host=$Host;Porta=$Porta;Status="Erro"}
    }
}

Write-Host ""
Write-Host "=== Teste de Portas ===" -ForegroundColor Cyan
@(80,443,3306) | ForEach-Object {
    $r = Test-Porta -Host "google.com" -Porta $_
    $c = if($r.Status -eq "Aberta"){"Green"}else{"Red"}
    Write-Host "  google.com:$_ -> $($r.Status)" -ForegroundColor $c
}

Write-Host ""
Write-Host "Funções concluídas!" -ForegroundColor Green