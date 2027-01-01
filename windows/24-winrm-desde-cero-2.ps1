# WinRM desde cero: administra otro PC con PowerShell y ciérralo después
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/24-winrm-desde-cero.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

Test-WSMan EQUIPO-B
$c = Get-Credential EQUIPO-B\soporte
Enter-PSSession -ComputerName EQUIPO-B -Credential $c
Get-Service Spooler
Start-Service Spooler      # es la reparación; si solo practicabas, Stop-Service Spooler
Exit-PSSession
Invoke-Command -ComputerName EQUIPO-B -Credential $c -ScriptBlock { (Get-CimInstance Win32_OperatingSystem).Caption }
