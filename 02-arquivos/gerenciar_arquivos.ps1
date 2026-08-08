# Gerenciamento de Arquivos e Pastas

# Criar estrutura de pastas
$basePath = "./teste_powershell"

Write-Host "=== Criando estrutura de pastas ==="
$pastas = @("documentos", "imagens", "backup")
foreach ($pasta in $pastas) {
    $fullPath = Join-Path $basePath $pasta
    New-Item -ItemType Directory -Path $fullPath -Force | Out-Null
    Write-Host "Criado: $fullPath"
}

# Criar arquivos de exemplo
Write-Host "
=== Criando arquivos ==="
1..5 | ForEach-Object {
    $arquivo = Join-Path $basePath "documentos" "arquivo_$_.txt"
    "Conteúdo do arquivo $_" | Out-File -FilePath $arquivo
    Write-Host "Criado: $arquivo"
}

# Listar conteúdo recursivo
Write-Host "
=== Estrutura criada ==="
Get-ChildItem -Path $basePath -Recurse | ForEach-Object {
    $indent = "  " * ($_.FullName.Split([IO.Path]::DirectorySeparatorChar).Count - $basePath.Split([IO.Path]::DirectorySeparatorChar).Count)
    Write-Host "$indent$($_.Name)"
}

# Copiar arquivos
Write-Host "
=== Copiando para backup ==="
Copy-Item -Path "$basePath/documentos/*" -Destination "$basePath/backup/" -Force
Write-Host "Arquivos copiados para backup/"

# Limpeza
Write-Host "
=== Limpando... ==="
Remove-Item -Path $basePath -Recurse -Force
Write-Host "Estrutura de teste removida."
