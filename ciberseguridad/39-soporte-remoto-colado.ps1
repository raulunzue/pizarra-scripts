# ¿Quién tiene abierto un soporte remoto en tu red? Cázalo con PowerShell
# Entrada: https://www.maquinasvirtuales.eu/pizarra/ciberseguridad/39-soporte-remoto-colado.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

$patron='anydesk|teamviewer|rustdesk|screenconnect|atera|splashtop|ngrok|cloudflared|tailscale'
# 1. Instalados
Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*,HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\* -ea 0 | ? DisplayName -match $patron | ft DisplayName,DisplayVersion
# 2. Servicios
Get-CimInstance Win32_Service | ? { "$($_.Name) $($_.PathName)" -match $patron } | ft Name,State,StartMode,StartName
# 3. Procesos y desde dónde corren
Get-CimInstance Win32_Process | ? Name -match $patron | ft ProcessId,Name,ExecutablePath
# 4. Conexiones
$ids=(Get-Process | ? Name -match $patron).Id
Get-NetTCPConnection | ? { $ids -contains $_.OwningProcess -and $_.State -in 'Established','Listen' } | ft LocalPort,RemoteAddress,RemotePort,State
# 5. Servicios recién creados
Get-WinEvent -FilterHashtable @{LogName='System';Id=7045;StartTime=(Get-Date).AddDays(-7)} | % { "$($_.TimeCreated)  $($_.Properties[0].Value)  $($_.Properties[1].Value)" }
