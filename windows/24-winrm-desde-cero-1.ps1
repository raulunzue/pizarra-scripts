# WinRM desde cero: administra otro PC con PowerShell y ciérralo después
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/24-winrm-desde-cero.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

$red = (Get-NetConnectionProfile -InterfaceAlias Ethernet).NetworkCategory
$servicio = Get-Service WinRM | Select-Object Status, StartType
$reglas = Get-NetFirewallRule -Name 'WINRM-HTTP-In-TCP*' | Select-Object Name, Enabled
$r = 'HKLM:\SOFTWARE\Microsoft\Windows\CurrentVersion\Policies\System'
$valor = (Get-ItemProperty $r).LocalAccountTokenFilterPolicy        # vacío = no existía
$red; $servicio; $reglas                                                     # apúntalo
Set-NetConnectionProfile -InterfaceAlias Ethernet -NetworkCategory Private   # solo si es tu red
