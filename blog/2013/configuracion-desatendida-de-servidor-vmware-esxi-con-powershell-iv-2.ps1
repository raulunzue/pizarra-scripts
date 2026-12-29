# Configuración desatendida de servidor VMware ESXi con powershell (IV)
# Publicado en El Blog de Negu (2013-01-25): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-iv/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

#Configuracion de Autoarranque de maquinas
Write-Host -foregroundcolor green "- Configuracion del autoarranque de las maquinas"

$ServidorHostStartPolicy = get-vmhoststartpolicy  -VMhost $ServidorHost
$ServidorHostStartPolicyVM = set-vmhoststartpolicy -vmhoststartpolicy $ServidorHostStartPolicy -Enabled:$true -StartDelay $TiempoAutoarranque -StopAction GuestShutDown -StopDelay $TiempoAutoarranque -WaitForHeartBeat:$true

#Fin Configuracion de Autoarranque de maquinas
