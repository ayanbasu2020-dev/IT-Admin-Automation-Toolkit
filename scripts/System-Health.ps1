# Windows System Health Check
# IT Admin Automation Toolkit
# License: MIT

$ErrorActionPreference = "Stop"

Write-Host "====================================" -ForegroundColor Cyan
Write-Host "       SYSTEM HEALTH REPORT         " -ForegroundColor Cyan
Write-Host "====================================" -ForegroundColor Cyan

# Operating System Information
$os = Get-CimInstance Win32_OperatingSystem

Write-Host "`nOperating System" -ForegroundColor Yellow
Write-Host "Computer Name: $env:COMPUTERNAME"
Write-Host "OS: $($os.Caption)"
Write-Host "Version: $($os.Version)"
Write-Host "Last Boot: $($os.LastBootUpTime)"

# CPU Information
Write-Host "`nCPU Information" -ForegroundColor Yellow

Get-CimInstance Win32_Processor |
    Select-Object Name, NumberOfCores, LoadPercentage |
    Format-Table -AutoSize

# Memory Information
$totalRAM = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
$freeRAM = [math]::Round($os.FreePhysicalMemory / 1MB, 2)

Write-Host "`nMemory Information" -ForegroundColor Yellow
Write-Host "Total RAM: $totalRAM GB"
Write-Host "Available RAM: $freeRAM GB"

# Disk Space Information
Write-Host "`nDisk Space" -ForegroundColor Yellow

Get-CimInstance Win32_LogicalDisk -Filter "DriveType=3" |
    Select-Object DeviceID,
        @{Name="TotalGB";Expression={
            [math]::Round($_.Size / 1GB, 2)
        }},
        @{Name="FreeGB";Expression={
            [math]::Round($_.FreeSpace / 1GB, 2)
        }} |
    Format-Table -AutoSize

Write-Host "`nHealth check completed." -ForegroundColor Green
