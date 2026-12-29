# Configuración desatendida de servidor VMware ESXi con powershell (II)
# Publicado en El Blog de Negu (2013-01-23): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-ii/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Configuracion NTP
Write-Host -foregroundcolor green "- Configuración NTP"
#Añadimos el servidor NTP
$ServidorNTPAdd = Add-VmHostNtpServer -NtpServer $ServidorNTP -VMHost $ServidorHost

#Reiniciamos el servicio
$ServidorNTPStart = Get-VmHostService -VMHost $ServidorHost | Where-Object {$_.key -eq "ntpd"} | Restart-VMHostService -Confirm:$false

#Lo configuramos como automatico
$ServidorNTPAuto = Get-VmHostService -VMHost $ServidorHost | Where-Object {$_.key -eq "ntpd"} | Set-VMHostService -Policy automatic 
#Fin Configuracion NTP
