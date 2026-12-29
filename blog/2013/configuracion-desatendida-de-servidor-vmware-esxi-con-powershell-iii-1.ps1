# Configuración desatendida de servidor VMware ESXi con powershell (III)
# Publicado en El Blog de Negu (2013-01-24): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-iii/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Configuracion DNS y Routing

Write-Host -foregroundcolor green "- Configuracion de DNS y Routing"
$vmHostNetworkInfo = Get-VmHostNetwork -VMHost $ServidorHost
$ServidorRedDNS = Set-VmHostNetwork -Network $vmHostNetworkInfo -DNSAddress $ServidoresDNS -DomainName $NombreDominio -SearchDomain $NombreDominio

#Fin Configuracion DNS y Routing
