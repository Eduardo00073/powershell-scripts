# Pipeline e Cmdlets Essenciais

# Get-Process: listar processos
Write-Host "=== Top 5 processos por uso de memória ==="
Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 Name, @{N='MB';E={[math]::Round($_.WorkingSet64/1MB,2)}}

# Get-Service: listar serviços
Write-Host "
=== Serviços em execução ==="
Get-Service | Where-Object { $_.Status -eq 'Running' } | Select-Object -First 10 Name, DisplayName

# Pipeline com Where-Object e ForEach-Object
Write-Host "
=== Arquivos .txt no diretório atual ==="
Get-ChildItem -Filter "*.ps1" | ForEach-Object {
    Write-Host "$($_.Name) - $([math]::Round($_.Length/1KB, 2)) KB"
}

# Exportar para CSV
Write-Host "
=== Exportando processos para CSV ==="
Get-Process | Select-Object Name, CPU, WorkingSet64 | Export-Csv -Path "processos.csv" -NoTypeInformation
Write-Host "Arquivo 'processos.csv' criado com sucesso!"
