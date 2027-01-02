# La máquina virtual que no has instalado tú
# Entrada: https://www.maquinasvirtuales.eu/pizarra/ciberseguridad/43-maquinas-virtuales-ocultas.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

# 1. Hipervisores instalados o activados
Get-ItemProperty HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\* | ? DisplayName -match 'VirtualBox|VMware|QEMU' | % DisplayName
Get-WindowsOptionalFeature -Online | ? FeatureName -match 'Hyper-V-All|VirtualMachinePlatform|Subsystem-Linux|HypervisorPlatform'
# 2. Procesos
Get-CimInstance Win32_Process | ? Name -match 'vbox|vmware|vmwp|qemu-system' | ft ProcessId,Name,SessionId
# 3. Discos virtuales recientes
Get-ChildItem C:\ProgramData,C:\Users -Recurse -Include *.vdi,*.vmdk,*.vhdx,*.qcow2 -ea 0 | ? LastWriteTime -gt (Get-Date).AddDays(-7)
# 4. Tarjetas de red virtuales
Get-NetAdapter | ? InterfaceDescription -match 'VirtualBox|VMware|Hyper-V|TAP'
