$noi = (Get-CimInstance Win32_Process -Filter "ProcessId=$PID").ParentProcessId
$starter = (Get-CimInstance Win32_Process -Filter "ProcessId=$noi").ParentProcessId
if ((Get-Process -Id $starter -ErrorAction SilentlyContinue).Name -eq 'explorer') { exit 10 }
exit 0
