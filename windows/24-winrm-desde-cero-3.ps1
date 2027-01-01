# WinRM desde cero: administra otro PC con PowerShell y ciérralo después
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/24-winrm-desde-cero.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

# EQUIPO-B
Disable-PSRemoting -Force
$reglas | ForEach-Object { Set-NetFirewallRule -Name $_.Name -Enabled $_.Enabled }
if ($null -eq $valor) { Remove-ItemProperty $r -Name LocalAccountTokenFilterPolicy }
else { Set-ItemProperty $r -Name LocalAccountTokenFilterPolicy -Value $valor }
Set-NetConnectionProfile -InterfaceAlias Ethernet -NetworkCategory $red
Set-Service WinRM -StartupType $servicio.StartType
if ($servicio.Status -eq 'Stopped') { Stop-Service WinRM }
# EQUIPO-A
Set-Item WSMan:\localhost\Client\TrustedHosts -Value $antes -Force
if ($servicioA -eq 'Stopped') { Stop-Service WinRM }
