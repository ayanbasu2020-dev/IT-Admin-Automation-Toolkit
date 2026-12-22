# DNS Diagnostics Tool
# IT Admin Automation Toolkit
# License: MIT
# Requires PowerShell on Windows

param(
    [string]$Domain = "example.com",
    [string]$DnsServer
)

$ErrorActionPreference = "Stop"

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "          DNS DIAGNOSTICS            " -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

Write-Host "`nConfigured DNS Servers" -ForegroundColor Yellow

Get-DnsClientServerAddress |
    Where-Object { $_.ServerAddresses } |
    Format-Table InterfaceAlias, AddressFamily, ServerAddresses -AutoSize

$RecordTypes = @("A", "AAAA", "MX", "NS", "TXT", "CNAME")

foreach ($Type in $RecordTypes) {

    Write-Host "`nChecking $Type records for $Domain" -ForegroundColor Yellow

    try {
        $Params = @{
            Name = $Domain
            Type = $Type
            DnsOnly = $true
            ErrorAction = "Stop"
        }

        if ($DnsServer) {
            $Params.Server = $DnsServer
        }

        Resolve-DnsName @Params | Format-Table -AutoSize
    }
    catch {
        Write-Warning "Lookup unsuccessful: $($_.Exception.Message)"
    }
}

Write-Host "`nDNS Cache Summary" -ForegroundColor Yellow

$Cache = @(Get-DnsClientCache)

Write-Host "Cached entries: $($Cache.Count)"

Write-Host "`nDNS diagnostics completed." -ForegroundColor Green
