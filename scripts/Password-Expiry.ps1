# Active Directory Password Expiry Report
# IT Admin Automation Toolkit
# License: MIT

param(
    [ValidateRange(1,365)]
    [int]$Days = 14,
    [string]$OutputPath = ".\Password-Expiry-Report.csv"
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory

    $Now = Get-Date
    $Cutoff = $Now.AddDays($Days)

    Write-Host "Checking password expiration..." -ForegroundColor Cyan

    $Users = Get-ADUser -Filter {
        Enabled -eq $true -and
        PasswordNeverExpires -eq $false
    } -Properties DisplayName,
        PasswordLastSet,
        msDS-UserPasswordExpiryTimeComputed

    $Report = foreach ($User in $Users) {

        $ExpiryValue = $User.'msDS-UserPasswordExpiryTimeComputed'

        if ($ExpiryValue -gt 0 -and
            $ExpiryValue -lt [long]::MaxValue) {

            $ExpiryDate = [datetime]::FromFileTime($ExpiryValue)

            if ($ExpiryDate -ge $Now -and
                $ExpiryDate -le $Cutoff) {

                [PSCustomObject]@{
                    Name = $User.DisplayName
                    Username = $User.SamAccountName
                    PasswordLastSet = $User.PasswordLastSet
                    ExpiryDate = $ExpiryDate
                    DaysRemaining = [math]::Ceiling(
                        ($ExpiryDate - $Now).TotalDays
                    )
                }
            }
        }
    }

    if (@($Report).Count -gt 0) {
        $Report |
            Sort-Object DaysRemaining |
            Export-Csv -Path $OutputPath `
                -NoTypeInformation -Encoding UTF8

        Write-Host "Report saved to $OutputPath" -ForegroundColor Green
    }
    else {
        Write-Host "No upcoming expirations found." -ForegroundColor Green
    }
}
catch {
    Write-Error "Password report failed: $($_.Exception.Message)"
}
