@echo off
set "port=5000"

echo [SYSTEM LOG] Monitoring port %port%...

powershell -Command ^
    "$listener = New-Object System.Net.Sockets.TcpListener([System.Net.IPAddress]::Any, %port%);" ^
    "$listener.Start();" ^
    "while($true) {" ^
    "    $client = $listener.AcceptTcpClient();" ^
    "    $reader = New-Object System.IO.StreamReader($client.GetStream());" ^
    "    $data = $reader.ReadToEnd();" ^
    "    Write-Host 'Data Entry:' $data -ForegroundColor Cyan;" ^
    "    $client.Close();" ^
    "}"
