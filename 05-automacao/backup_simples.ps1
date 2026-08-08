# Script de Backup Simples

param(
    [string]$Origem = "C:\Users\$env:USERNAME\Documents",
    [string]$Destino = "C:\Backup"
)

$timestamp = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"
$pastaBackup = Join-Path $Destino "backup_$timestamp"

Write-Host "========================================="
Write-Host "     BACKUP AUTOMATIZADO"
Write-Host "========================================="
Write-Host "Origem:  $Origem"
Write-Host "Destino: $pastaBackup"
Write-Host "Data:    $(Get-Date -Format 'dd/MM/yyyy HH:mm:ss')"
Write-Host "========================================="

# Verificar se a origem existe
if (-not (Test-Path $Origem)) {
    Write-Host "ERRO: Pasta de origem não encontrada!" -ForegroundColor Red
    exit 1
}

# Criar pasta de destino
New-Item -ItemType Directory -Path $pastaBackup -Force | Out-Null

# Copiar arquivos
Write-Host "
Copiando arquivos..."
$arquivos = Get-ChildItem -Path $Origem -Recurse -File
$total = $arquivos.Count
$contador = 0

foreach ($arquivo in $arquivos) {
    $contador++
    $relativePath = $arquivo.FullName.Substring($Origem.Length)
    $destPath = Join-Path $pastaBackup $relativePath
    $destDir = Split-Path $destPath -Parent
    
    if (-not (Test-Path $destDir)) {
        New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    }
    
    Copy-Item -Path $arquivo.FullName -Destination $destPath -Force
    
    $pct = [math]::Round($contador / $total * 100)
    Write-Progress -Activity "Backup em andamento" -Status "$pct% ($contador/$total)" -PercentComplete $pct
}

# Relatório final
$tamanhoTotal = ($arquivos | Measure-Object -Property Length -Sum).Sum
Write-Host "
========================================="
Write-Host "BACKUP CONCLUÍDO!"
Write-Host "Arquivos copiados: $total"
Write-Host "Tamanho total: $([math]::Round($tamanhoTotal / 1MB, 2)) MB"
Write-Host "Salvo em: $pastaBackup"
Write-Host "========================================="
