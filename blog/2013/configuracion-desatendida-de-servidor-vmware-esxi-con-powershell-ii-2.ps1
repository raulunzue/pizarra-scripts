# Configuración desatendida de servidor VMware ESXi con powershell (II)
# Publicado en El Blog de Negu (2013-01-23): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-ii/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Configuracion Licencias

#Requisito: 1 clave de licencia por cada tipo (Enterprise o Standard)
Write-Host -foregroundcolor green "- Configuración de la licencia"
#Obtenemos la instancia del servidor
$ServidorInstancia = Get-View ServiceInstance
#Obtenemos el objeto de administracion de las licencias
$LicenciaManager = Get-View $ServidorInstancia.Content.licenseManager
$LicenciaManagerAsignacion = Get-View $LicenciaManager.licenseAssignmentManager 

#Obtenemos las licencias
$Licencias = $LicenciaManager.Licenses
#Tenemos que elegiir la licencia correspondiente al host
$LicenciaServidor = $LicenciaManager.Licenses | where {$_.Name -eq $TipoLicenciaServidor} 

#Obtenemos la clave de cada licencia
$LicenciaServidorClave = $LicenciaServidor.LicenseKey

#Obtenemos el id del host
$ServidorHostView = Get-VMHost $NombreServidor | Get-View
$ServidorHostId = $ServidorHostView.Config.Host.Value 

#Asignamos la licencia
$Licencia = New-Object VMware.Vim.LicenseManagerLicenseInfo
$Licencia.LicenseKey = $LicenciaServidorClave
$ServidorLicencia = $LicenciaManagerAsignacion.UpdateAssignedLicense($ServidorHostId, $Licencia.LicenseKey,$null)
