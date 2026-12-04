#!/bin/bash
# Author: Bhavya (2601730019)
p() { powershell.exe -NoProfile -Command "$1" | tr -d '\r'; }
echo "===== Bhavya | 2601730019 | $(date) ====="
echo "CPU Model : $(p '(Get-CimInstance Win32_Processor | Select-Object -First 1).Name')"
echo "CPU Cores : $(p '(Get-CimInstance Win32_Processor | Measure-Object NumberOfCores -Sum).Sum')"
echo "Memory    : Total $(p '[math]::Round((Get-CimInstance Win32_ComputerSystem).TotalPhysicalMemory/1GB,1)') GB, Used $(p '$o=Get-CimInstance Win32_OperatingSystem; [math]::Round(($o.TotalVisibleMemorySize-$o.FreePhysicalMemory)/1MB,1)') GB"
echo "--- Top 3 processes by CPU ---"
p 'Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 | ForEach-Object { $_.ProcessName + " (CPU " + [math]::Round($_.CPU,1) + "s)" }'
echo "Report generated successfully."
