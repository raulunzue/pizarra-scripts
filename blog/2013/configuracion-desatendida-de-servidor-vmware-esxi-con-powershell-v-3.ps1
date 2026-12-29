# Configuración desatendida de servidor VMware ESXi con powershell (V)
# Publicado en El Blog de Negu (2013-01-26): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-v/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Ponemos en modo mantenimiento
$ServidorHost | Set-VMHost -State maintenance  | out-null

#Cambiamos la password del root del servidor
Connect-VIServer -Server $NombreServidor -User $Usuarioroot -Password $Passwordroot
Set-VMHostAccount -UserAccount $Usuarioroot -Password $NuevaPasswordroot
Disconnect-VIServer -Server $NombreServidor -Confirm:$False

#Desconectamos del servidor vCenter
Disconnect-VIServer $vCenter -Confirm:$False
