# =====================================================================
# LOOPS E CONDICIONAIS NO POWERSHELL
# =====================================================================

Write-Host "=== Condicionais ===" -ForegroundColor Cyan

$nota = 8.5
if ($nota -ge 9) { Write-Host "A - Excelente!" }
elseif ($nota -ge 7) { Write-Host "B - Bom! ($nota)" }
elseif ($nota -ge 5) { Write-Host "C - Regular ($nota)" }
else { Write-Host "Reprovado ($nota)" -ForegroundColor Red }

$dia = (Get-Date).DayOfWeek
switch ($dia) {
    "Saturday" { Write-Host "Fim de semana!" -ForegroundColor Green }
    "Sunday"   { Write-Host "Domingo!" -ForegroundColor Green }
    default    { Write-Host "Dia útil: $dia" }
}

Write-Host ""
Write-Host "=== Loops ===" -ForegroundColor Cyan

# ForEach-Object
@("JS","Python","Java","C#") | ForEach-Object { Write-Host "  -> $_" }

# For - Tabuada do 7
Write-Host "Tabuada do 7:"
for ($i = 1; $i -le 10; $i++) {
    Write-Host "  7 x $i = $(7 * $i)"
}

# Pipeline
Write-Host ""
Write-Host "=== Pipeline ===" -ForegroundColor Cyan
$r = (1..20) | Where-Object { $_ % 2 -eq 0 } | ForEach-Object { $_ * $_ } | Measure-Object -Sum
Write-Host "Soma dos quadrados pares 1-20: $($r.Sum)"

Get-Process | Sort-Object WorkingSet64 -Descending | Select-Object -First 5 | ForEach-Object {
    Write-Host ("  {0,-25} {1,8} MB" -f $_.Name, [math]::Round($_.WorkingSet64/1MB,1))
}

Write-Host ""
Write-Host "Loops concluídos!" -ForegroundColor Green