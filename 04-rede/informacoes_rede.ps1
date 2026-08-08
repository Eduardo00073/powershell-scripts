# Informações de Rede

Write-Host "========================================="
Write-Host "     INFORMAÇÕES DE REDE"
Write-Host "========================================="

# Adaptadores de rede ativos
Write-Host "
--- ADAPTADORES ATIVOS ---"
Get-NetAdapter | Where-Object { $_.Status -eq 'Up' } | ForEach-Object {
    Write-Host "Nome: $($_.Name)"
    Write-Host "  Tipo: $($_.InterfaceDescription)"
    Write-Host "  MAC: $($_.MacAddress)"
    Write-Host "  Velocidade: $($_.LinkSpeed)"
    Write-Host ""
}

# Endereços IP
Write-Host "--- ENDEREÇOS IP ---"
Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.IPAddress -ne '127.0.0.1' } | ForEach-Object {
    Write-Host "Interface: $($_.InterfaceAlias) | IP: $($_.IPAddress)/$($_.PrefixLength)"
}

# DNS
Write-Host "
--- SERVIDORES DNS ---"
Get-DnsClientServerAddress -AddressFamily IPv4 | Where-Object { $_.ServerAddresses } | ForEach-Object {
    Write-Host "$($_.InterfaceAlias): $($_.ServerAddresses -join ', ')"
}

# Teste de conectividade
Write-Host "
--- TESTE DE CONECTIVIDADE ---"
$sites = @("google.com", "github.com", "microsoft.com")
foreach ($site in $sites) {
    $result = Test-Connection -ComputerName $site -Count 1 -Quiet -ErrorAction SilentlyContinue
    $status = if ($result) { "✓ Online" } else { "✗ Offline" }
    Write-Host "$status - $site"
}
