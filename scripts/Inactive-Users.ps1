# Active Directory Inactive User Report
# IT Admin Automation Toolkit
# License: MIT
# Requires Active Directory PowerShell Module

param(
    [ValidateRange(1,3650)]
    [int]$InactiveDays = 90,

    [string]$OutputPath = ".\Inactive-Users-Report.csv"
)

$ErrorActionPreference = "Stop"

try {
    Import-Module ActiveDirectory

    $CutoffDate = (Get-Date).AddDays(-$InactiveDays)

    Write-Host "Checking inactive AD users..." -ForegroundColor Cyan

    $Users = Get-ADUser -Filter { Enabled -eq $true } `
        -Properties DisplayName,
        LastLogonDate,
        Department,
        Created,
        PasswordLastSet

    $Report = @(
        foreach ($User in $Users) {

            $LastActivity = if ($User.LastLogonDate) {
                $User.LastLogonDate
            }
            else {
                $User.Created
            }

            if ($LastActivity -lt $CutoffDate) {

                [PSCustomObject]@{
                    Name = $User.DisplayName
                    Username = $User.SamAccountName
                    Department = $User.Department
                    Enabled = $User.Enabled
                    Created = $User.Created
                    LastLogon = $User.LastLogonDate
                    PasswordLastSet = $User.PasswordLastSet
                    DaysSinceActivity = [math]::Floor(
                        ((Get-Date) - $LastActivity).TotalDays
                    )
                    Status = if ($User.LastLogonDate) {
                        "Potentially Inactive"
                    }
                    else {
                        "No Recorded Logon"
                    }
                }
            }
        }
    )

    if ($Report.Count -eq 0) {
        Write-Host "No matching accounts found." -ForegroundColor Green
        return
    }

    $Report |
        Sort-Object DaysSinceActivity -Descending |
        Export-Csv -Path $OutputPath `
            -NoTypeInformation -Encoding UTF8

    Write-Host "Matching accounts: $($Report.Count)"
    Write-Host "Report saved to $OutputPath" -ForegroundColor Green
}
catch {
    Write-Error "Inactive user report failed: $($_.Exception.Message)"
}
