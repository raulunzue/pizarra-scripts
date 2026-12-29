# Configurar servicio NTP de servidor VMware ESXi con PowerCLI
# Publicado en El Blog de Negu (2012-12-23): https://www.maquinasvirtuales.eu/configurar-servicio-ntp-de-servidor-vmware-esxi-con-powercli/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Declaración de variables
    $vCenter = "vcenter01.localdomain.local"
    $ServidorNTP = "es.pool.ntp.org"
    $NombreServidor = "esxi01.localdomain.local"
#Nos conectamos al vCenter
    Connect-VIServer $vCenter
#Obtenemos el objeto host
    $ServidorHost = Get-VMHost $NombreServidor
#Añadimos el servidor NTP
    $ServidorNTPAdd = Add-VmHostNtpServer -NtpServer $ServidorNTP -VMHost $ServidorHost
#Reiniciamos el servicio
    $ServidorNTPStart = Get-VmHostService -VMHost $ServidorHost | Where-Object {$_.key -eq "ntpd"} | Restart-VMHostService -Confirm:$false
#Lo configuramos como automatico
    $ServidorNTPAuto = Get-VmHostService -VMHost $ServidorHost | Where-Object {$_.key -eq "ntpd"} | Set-VMHostService -Policy automatic
#Nos desconectamos del vCenter
    Disconnect-VIServer -Server $vCenter -Confirm:$False
