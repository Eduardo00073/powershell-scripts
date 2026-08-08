# =====================================================================
# FUNDAMENTOS DO POWERSHELL — Variáveis, Tipos e Operadores
# =====================================================================

# 1. Variáveis e Tipos
Write-Host "=== Variáveis e Tipos ===" -ForegroundColor Cyan
$nome = "Eduardo Junior"
$idade = 35
$professor = $true
$pi = 3.14159
$agora = Get-Date
Write-Host "Nome:     $nome"
Write-Host "Idade:    $idade anos"
Write-Host "Prof.:    $professor"
Write-Host "Pi:       $pi"
Write-Host "Data:     $($agora.ToString('dd/MM/yyyy HH:mm'))"

# 2. Strings
Write-Host ""
Write-Host "=== Strings ===" -ForegroundColor Cyan
$texto = "  Aprender PowerShell é incrível!  "
Write-Host "Length:  $($texto.Length)"
Write-Host "Trim:    $($texto.Trim())"
Write-Host "Upper:   $($texto.ToUpper())"
Write-Host "Replace: $($texto.Replace('incrível', 'muito útil'))"

# 3. Arrays
Write-Host ""
Write-Host "=== Arrays ===" -ForegroundColor Cyan
$linguagens = @("JavaScript", "Python", "Java", "C#", "PHP")
$numeros = 1..10
Write-Host "Linguagens: $($linguagens -join ', ')"
Write-Host "Primeiro:   $($linguagens[0])"
Write-Host "Último:     $($linguagens[-1])"
Write-Host "Count:      $($linguagens.Count)"
$linguagens += "TypeScript"
$com_S = $linguagens | Where-Object { $_ -like "*s*" }
Write-Host "Com 's':    $($com_S -join ', ')"

# 4. Hashtable
Write-Host ""
Write-Host "=== Hashtable ===" -ForegroundColor Cyan
$config = @{ Host="localhost"; Porta=3000; SSL=$false; DB="EduDB" }
Write-Host "Host: $($config.Host) | Porta: $($config.Porta)"
$config["Ambiente"] = "Desenvolvimento"
Write-Host "Chaves: $($config.Keys -join ', ')"

# 5. Operadores
Write-Host ""
Write-Host "=== Operadores ===" -ForegroundColor Cyan
Write-Host "10 -gt 5: $(10 -gt 5)"
Write-Host "10 -lt 5: $(10 -lt 5)"
Write-Host "10 -eq 10: $(10 -eq 10)"
Write-Host "abc -like a*: $('abc' -like 'a*')"
Write-Host "abc -match: $('abc' -match '^[a-z]+$')"
$a = $true; $b = $false
Write-Host "AND: $($a -and $b) | OR: $($a -or $b) | NOT: $(-not $b)"

Write-Host ""
Write-Host "Fundamentos concluídos!" -ForegroundColor Green