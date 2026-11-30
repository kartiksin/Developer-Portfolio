
#!/usr/bin/env bash
# Author: Kartik Singh | Roll No: 2601730395
# Purpose: Display system information using Windows PowerShell.

set -o pipefail

echo "=================================================="
echo " SYSTEM INFORMATION REPORT"
echo " Name: Kartik Singh"
echo " Roll No: 2601730395"
echo " Date: $(date '+%Y-%m-%d %H:%M:%S %Z')"
echo "=================================================="

echo
echo "CPU INFORMATION:"
powershell.exe -NoProfile -Command '
$cpu = Get-CimInstance Win32_Processor
"Model: " + $cpu.Name.Trim()
"Logical CPUs: " + $cpu.NumberOfLogicalProcessors
'

echo
echo "MEMORY INFORMATION:"
powershell.exe -NoProfile -Command '
$os = Get-CimInstance Win32_OperatingSystem
$total = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
$free = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
$used = [math]::Round($total - $free, 2)
"Total memory: $total GB"
"Used memory: $used GB"
"Available memory: $free GB"
'

echo
echo "TOP 3 PROCESSES BY CPU USAGE:"
powershell.exe -NoProfile -Command '
Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 Name, Id, CPU | Format-Table -AutoSize
'

echo
echo "Report generated successfully."
