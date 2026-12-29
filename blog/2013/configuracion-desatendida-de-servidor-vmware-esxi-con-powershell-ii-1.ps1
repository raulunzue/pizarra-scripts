# Configuración desatendida de servidor VMware ESXi con powershell (II)
# Publicado en El Blog de Negu (2013-01-23): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-ii/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Nos conectamos al servidor vCenter
$ConexionVCenter = Connect-VIServer $vCenter

Write-Host -foregroundcolor green "Inicio de la configuración del servidor $NombreServidor"

#Añadimos el servidor al vCenter
Write-Host -foregroundcolor green "- Añadimos el servidor al vCenter"
$ServidorHostAdd = Add-VMHost -Name $NombreServidor -Force -Location (get-datacenter $NombreDatacenter) -User $Usuarioroot -Password $Passwordroot 

#Obtenemos el objeto
$ServidorHost = Get-VMHost $NombreServidor

#Lo sacamos del modo mantenimiento si lo está
Write-Host -foregroundcolor green "- Lo sacamos de modo mantenimiento"
$ServidorHost | Set-VMHost -State connected  | out-null
