# Active Directory Account Lockout Diagnostics
# IT Admin Automation Toolkit
# License: MIT

param(
    [string]$OutputPath = ".\Locked-Accounts.csv"
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory

    Write-Host "Checking locked AD accounts..." -ForegroundColor Cyan

    $LockedUsers = @(
        Search-ADAccount -LockedOut -UsersOnly |
        ForEach-Object {
            Get-ADUser -Identity $_.DistinguishedName `
                -Properties LockedOut, LastLogonDate,
                BadPwdCount, LastBadPasswordAttempt,
                AccountLockoutTime
        }
    )

    if ($LockedUsers.Count -eq 0) {
        Write-Host "No locked accounts found." -ForegroundColor Green
        return
    }

    $Report = $LockedUsers | Select-Object `
        Name,
        SamAccountName,
        Enabled,
        LockedOut,
        BadPwdCount,
        LastBadPasswordAttempt,
        AccountLockoutTime,
        LastLogonDate

    $Report | Format-Table -AutoSize

    $Report | Export-Csv `
        -Path $OutputPath `
        -NoTypeInformation `
        -Encoding UTF8

    Write-Host "Locked accounts: $($LockedUsers.Count)" -ForegroundColor Yellow
    Write-Host "Report saved to: $OutputPath" -ForegroundColor Green
}
catch {
    Write-Error "Diagnostics failed: $($_.Exception.Message)"
}
