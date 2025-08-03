# ————————————————————————————————
#     Import DHCP reservations
# ————————————————————————————————
Import-Module DhcpServer
$csvPath = Join-Path $PSScriptRoot 'DHCPReservations.csv'

Import-Csv $csvPath | ForEach-Object {
    $scopeId = $_.ScopeId
    $ipToAdd = $_.IPAddress

    # get every reservation in that scope, then pick the one matching our IP
    $existing = Get-DhcpServerv4Reservation -ScopeId $scopeId |
                Where-Object { $_.IPAddress -eq $ipToAdd }

    if (-not $existing) {
        Add-DhcpServerv4Reservation `
          -ScopeId     $scopeId `
          -IPAddress   $ipToAdd `
          -ClientId    $_.ClientId `
          -Name        $_.Name `
          -Type        $_.Type `
          -Description $_.Description

        Write-Host "Added reservation $ipToAdd to scope $scopeId" -ForegroundColor Green
    }
    else {
        Write-Host "Skipping existing reservation $ipToAdd in scope $scopeId" -ForegroundColor Yellow
    }
}
