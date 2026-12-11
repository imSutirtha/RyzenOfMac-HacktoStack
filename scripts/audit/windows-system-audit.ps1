<#
.SYNOPSIS
    Read-only Windows system and developer toolchain audit script for Diva.
.DESCRIPTION
    Collects OS, hardware, storage, and installed developer tool versions
    without modifying any files, registry keys, or system settings.
    Intended to be executed on Windows 11 Pro (Diva), not on macOS.
#>

$ErrorActionPreference = 'SilentlyContinue'

function Write-Section($Title) {
    Write-Host "`n=== $Title ===" -ForegroundColor Cyan
}

function Report-Command($Label, $Command, $Args) {
    $cmd = Get-Command $Command -ErrorAction SilentlyContinue
    if ($null -ne $cmd) {
        $out = (& $Command @Args 2>&1 | Select-Object -First 1)
        Write-Host ("{0,-20} {1}" -f "${Label}:", $out)
    } else {
        Write-Host ("{0,-20} not found" -f "${Label}:")
    }
}

Write-Section "System & Hardware"
$os = Get-CimInstance Win32_OperatingSystem
$cs = Get-CimInstance Win32_ComputerSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$gpu = Get-CimInstance Win32_VideoController | Select-Object -First 1

Write-Host ("{0,-20} {1}" -f "Computer Name:", $env:COMPUTERNAME)
Write-Host ("{0,-20} {1} (Build {2})" -f "OS:", $os.Caption, $os.BuildNumber)
Write-Host ("{0,-20} {1}" -f "Architecture:", $env:PROCESSOR_ARCHITECTURE)
Write-Host ("{0,-20} {1}" -f "CPU:", $cpu.Name)
Write-Host ("{0,-20} {1}" -f "GPU:", $gpu.Name)
$ramGb = [math]::Round($cs.TotalPhysicalMemory / 1GB, 2)
Write-Host ("{0,-20} {1} GB" -f "RAM:", $ramGb)

Write-Section "Storage Volumes"
Get-Volume | Where-Object { $_.DriveLetter } | Select-Object DriveLetter, FileSystemLabel, FileSystem,
    @{Name='SizeGB';Expression={[math]::Round($_.Size/1GB, 2)}},
    @{Name='FreeGB';Expression={[math]::Round($_.SizeRemaining/1GB, 2)}} | Format-Table -AutoSize

Write-Section "Developer Tools"
Report-Command "winget" "winget" @("--version")
Report-Command "Git" "git" @("--version")
Report-Command "Java" "java" @("-version")
Report-Command "Maven" "mvn" @("-version")
Report-Command "Gradle" "gradle" @("-version")
Report-Command "Node.js" "node" @("-v")
Report-Command "npm" "npm" @("-v")
Report-Command "Python" "python" @("--version")
Report-Command "VS Code" "code" @("--version")
