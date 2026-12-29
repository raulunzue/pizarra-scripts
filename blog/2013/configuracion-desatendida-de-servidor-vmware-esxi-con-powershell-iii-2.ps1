# Configuración desatendida de servidor VMware ESXi con powershell (III)
# Publicado en El Blog de Negu (2013-01-24): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-iii/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Integracion con Directorio Activo
Write-Host -foregroundcolor green "- Integracion con Directorio Activo: Introduce el usuario sin el dominio"

$ServidorHostAuth=get-vmhostauthentication -VMhost $ServidorHost
$ServidorHostAuthDA = Set-vmhostauthentication -Domain $NombreDominio -JoinDomain -VMHostAuthentication $ServidorHostAuth -Confirm:$false 

#Fin Integracion con Directorio Activo
