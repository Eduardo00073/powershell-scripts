# =====================================================================
# LIMPEZA DE LOGS ANTIGOS — PowerShell
# Apaga logs com mais de N dias em uma pasta destino
# Uso: .\limpeza_logs.ps1 -Pasta "C:\Logs" -DiasRetencao 30
# =====================================================================

param(
    [string]$Pasta = "C:\Windows\Temp",
    [int]$DiasRetencao = 30,
    [string[]]$Extensoes = @("*.log", "*.tmp", "*.bak"),
    [switch]$Simular
)

$corte = (Get-Date).AddDays(-$DiasRetencao)
$total = 0; $bytes = 0; $erros = 0

Write-Host "=== Limpeza de Logs ===" -ForegroundColor Cyan
Write-Host "Pasta:         $Pasta"
Write-Host "Retencao:      $DiasRetencao dias (antes de $($corte.ToString('dd/MM/yyyy')))"
Write-Host "Extensoes:     $($Extensoes -join ', ')"
if ($Simular) { Write-Host "MODO SIMULACAO — nenhum arquivo sera apagado" -ForegroundColor Yellow }
Write-Host ""

foreach ($ext in $Extensoes) {
    $arquivos = Get-ChildItem -Path $Pasta -Filter $ext -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.LastWriteTime -lt $corte -and -not $_.PSIsContainer }
    foreach ($arq in $arquivos) {
        $bytes += $arq.Length
        $total++
        Write-Host "  [DEL] $($arq.FullName) ($([math]::Round($arq.Length/1KB,1)) KB)"
        if (-not $Simular) {
            try { Remove-Item $arq.FullName -Force } catch { $erros++ }
        }
    }
}

Write-Host ""
Write-Host "=== Resultado ===" -ForegroundColor Cyan
Write-Host "Arquivos: $total"
Write-Host "Espaco:   $([math]::Round($bytes/1MB,2)) MB"
Write-Host "Erros:    $erros"
if ($Simular) { Write-Host "(Execute sem -Simular para deletar de verdade)" -ForegroundColor Yellow }
else { Write-Host "Limpeza concluida!" -ForegroundColor Green }