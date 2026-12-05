
#!/bin/bash
# Author: B. Teja Sai Karthik

echo "========================================"
echo "System Information Report"
echo "Name: B. Teja Sai Karthik"
echo "Roll Number: 26010110041"
echo "Date: $(date +%-d-%-m-%Y)"
echo "========================================"

echo ""
echo "CPU Information:"
powershell.exe -NoProfile -Command "Get-CimInstance Win32_Processor | Select-Object -First 1 -ExpandProperty Name"
powershell.exe -NoProfile -Command "(Get-CimInstance Win32_ComputerSystem).NumberOfLogicalProcessors"

echo ""
echo "Memory Information:"
powershell.exe -NoProfile -Command '$m=Get-CimInstance Win32_OperatingSystem; "Total Memory: {0:N2} GB" -f ($m.TotalVisibleMemorySize/1MB); "Used Memory: {0:N2} GB" -f (($m.TotalVisibleMemorySize-$m.FreePhysicalMemory)/1MB)'

echo ""
echo "Top 3 Processes by CPU Usage:"
powershell.exe -NoProfile -Command "Get-Process | Sort-Object CPU -Descending | Select-Object -First 3 ProcessName,Id,CPU | Format-Table -AutoSize"

echo "Report generated successfully."
