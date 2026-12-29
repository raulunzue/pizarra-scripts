# PowerShell para soporte técnico: diez comandos y tres scripts para el inventario de un PC
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/21-powershell-para-soporte-tecnico.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

(Get-CimInstance Win32_BIOS).SerialNumber                                  # número de serie
Get-CimInstance Win32_ComputerSystem | Select-Object Manufacturer,Model    # fabricante y modelo
Get-CimInstance Win32_BIOS | Select-Object SMBIOSBIOSVersion,ReleaseDate   # BIOS
Get-CimInstance Win32_Processor | Select-Object Name,NumberOfCores         # CPU
Get-CimInstance Win32_PhysicalMemory | Select-Object Manufacturer,Capacity,Speed   # RAM
Get-PhysicalDisk | Select-Object FriendlyName,MediaType,HealthStatus,Size  # disco y salud
Get-NetIPConfiguration                                                     # IP, puerta de enlace, DNS
Get-NetAdapter | Select-Object Name,MacAddress,Status                      # MAC y estado
Get-ComputerInfo | Select-Object WindowsProductName,WindowsVersion,OsBuildNumber
Get-HotFix | Sort-Object InstalledOn -Descending | Select-Object -First 10
Get-LocalUser | Select-Object Name,Enabled ; quser
