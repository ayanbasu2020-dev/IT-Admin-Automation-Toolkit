# Active Directory User Reporting Tool
# IT Admin Automation Toolkit
# License: MIT
# Requires Active Directory PowerShell Module

param(
    [string]$OutputPath = ".\AD-User-Report.csv"
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory

    Write-Host "Generating AD User Report..." -ForegroundColor Cyan

    $Users = Get-ADUser -Filter * -Properties `
        DisplayName,
        EmailAddress,
        Department,
        Title,
        Enabled,
        LastLogonDate,
        PasswordLastSet,
        PasswordNeverExpires,
        LockedOut,
        Created

    $Report = $Users | Select-Object `
        Name,
        SamAccountName,
        DisplayName,
        EmailAddress,
        Department,
        Title,
        Enabled,
        LastLogonDate,
        PasswordLastSet,
        PasswordNeverExpires,
        LockedOut,
        Created

    $Report | Export-Csv `
        -Path $OutputPath `
        -NoTypeInformation `
        -Encoding UTF8

    Write-Host "`nReport generated successfully." -ForegroundColor Green
    Write-Host "Total Users: $(@($Users).Count)"
    Write-Host "Enabled Users: $(@($Users | Where-Object Enabled).Count)"
    Write-Host "Disabled Users: $(@($Users | Where-Object { -not $_.Enabled }).Count)"
    Write-Host "Locked Accounts: $(@($Users | Where-Object LockedOut).Count)"
    Write-Host "Report saved to: $OutputPath"
}
catch {
    Write-Error "Report generation failed: $($_.Exception.Message)"
}
