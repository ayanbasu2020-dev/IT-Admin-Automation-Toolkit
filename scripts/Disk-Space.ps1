# Disk Space Monitoring Tool
# IT Admin Automation Toolkit
# License: MIT
# Requires Windows PowerShell or PowerShell on Windows

param(
    [ValidateRange(1,100)]
    [int]$WarningThreshold = 20,

    [ValidateRange(1,100)]
    [int]$CriticalThreshold = 10,

    [string]$OutputPath = ".\Disk-Space-Report.csv"
)

$ErrorActionPreference = "Stop"

try {
    if ($CriticalThreshold -ge $WarningThreshold) {
        throw "Critical threshold must be below warning threshold."
    }

    Write-Host "Checking disk space..." -ForegroundColor Cyan

    $Disks = Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3"

    $Report = foreach ($Disk in $Disks) {

        if ($Disk.Size -le 0) {
            continue
        }

        $FreePercent = [math]::Round(
            ($Disk.FreeSpace / $Disk.Size) * 100, 2
        )

        $Status = if ($FreePercent -le $CriticalThreshold) {
            "Critical"
        }
        elseif ($FreePercent -le $WarningThreshold) {
            "Warning"
        }
        else {
            "Healthy"
        }

        [PSCustomObject]@{
            ComputerName = $env:COMPUTERNAME
            Drive = $Disk.DeviceID
            TotalGB = [math]::Round($Disk.Size / 1GB, 2)
            FreeGB = [math]::Round($Disk.FreeSpace / 1GB, 2)
            FreePercent = $FreePercent
            Status = $Status
        }
    }

    $Report | Format-Table -AutoSize

    $Report | Export-Csv -Path $OutputPath `
        -NoTypeInformation -Encoding UTF8

    Write-Host "Report saved to $OutputPath" -ForegroundColor Green
}
catch {
    Write-Error "Disk monitoring failed: $($_.Exception.Message)"
}
