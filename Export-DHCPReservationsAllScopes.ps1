# ————————————————————————————————
#     Export DHCP reservations
# ————————————————————————————————
Import-Module DhcpServer

Get-DhcpServerv4Scope | ForEach-Object {
    Get-DhcpServerv4Reservation -ScopeId $_.ScopeId |
      Select-Object ScopeId, IPAddress, ClientId, Name, Type, Description
} |
Export-Csv $PSScriptRoot\DHCPReservations.csv -NoTypeInformation