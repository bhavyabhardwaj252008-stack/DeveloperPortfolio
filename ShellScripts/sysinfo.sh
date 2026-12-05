#!/bin/bash
# Author: Bhavya Bhardwaj (Roll No. 2601730019)
export PATH="$PATH:/c/Windows/System32/WindowsPowerShell/v1.0"

echo '=============================================='
echo " SYSTEM INFORMATION REPORT"
echo " Name: Bhavya Bhardwaj | Roll No: 2601730019 | Date: $(date)"
echo '=============================================='

echo
echo '[CPU]'
if command -v lscpu > /dev/null 2>&1; then
  lscpu | grep -E 'Model name|^CPU[(]s[)]|^Core[(]s[)] per socket'
else
  echo "Model: $(grep -m1 'model name' /proc/cpuinfo | cut -d: -f2 | xargs)"
  echo "Cores (logical): $(nproc)"
fi

echo
echo '[MEMORY]'
if command -v free > /dev/null 2>&1; then
  free -h | awk '/^Mem:/ {print "Total: " $2 "  Used: " $3}'
else
  awk -v CONVFMT=%.1f '/^MemTotal/ {t=$2} /^MemFree/ {f=$2} END {print "Total: " t/1048576 " GB  Used: " (t-f)/1048576 " GB"}' /proc/meminfo
fi

echo
echo '[TOP 3 PROCESSES BY CPU]'
if [ "$(uname -s)" = "Linux" ]; then
  ps aux | sort -nrk 3,3 | head -3
else
  powershell.exe -NoProfile -Command 'Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 Name,Id,CPU | Format-Table -AutoSize' | tr -d '\r'
fi

echo
echo '=============================================='
echo ' Report generated successfully.'
echo '=============================================='
