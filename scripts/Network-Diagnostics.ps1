# Network Diagnostics Tool
# IT Admin Automation Toolkit
# License: MIT
# Requires Windows PowerShell 5.1 or PowerShell 7 on Windows

param(
    [string]$Target = "google.com"
)

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "       NETWORK DIAGNOSTICS          " -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Network Adapter Information
Write-Host "`nNetwork Adapters" -ForegroundColor Yellow

Get-NetAdapter |
    Select-Object Name, Status, LinkSpeed |
    Format-Table -AutoSize

# IP Configuration
Write-Host "`nIP Configuration" -ForegroundColor Yellow

Get-NetIPConfiguration

# DNS Configuration
Write-Host "`nDNS Servers" -ForegroundColor Yellow

Get-DnsClientServerAddress -AddressFamily IPv4 |
    Format-Table -AutoSize

# Connectivity Test
Write-Host "`nConnectivity Test" -ForegroundColor Yellow

Test-Connection -ComputerName $Target -Count 2

# DNS Resolution
Write-Host "`nDNS Resolution" -ForegroundColor Yellow

Resolve-DnsName $Target -ErrorAction Continue

# HTTPS Connectivity
Write-Host "`nHTTPS Port Test" -ForegroundColor Yellow

Test-NetConnection -ComputerName $Target -Port 443

Write-Host "`nDiagnostics completed." -ForegroundColor Green
