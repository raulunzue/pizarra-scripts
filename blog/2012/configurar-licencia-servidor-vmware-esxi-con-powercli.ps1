# Configurar licencia en servidor VMware ESXi con PowerCli
# Publicado en El Blog de Negu (2012-12-21): https://www.maquinasvirtuales.eu/configurar-licencia-servidor-vmware-esxi-con-powercli/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Nos conectamos al servidor vcenter
    $vCenter = vcenter01
    Connect-VIServer $vCenter
#Obtenemos el nombre de la licencia que queremos asignar al host
    $TipoLicenciaServidor = "VMware vSphere 5 Standard"
#Obtenemos la instancia del servidor
    $ServidorInstancia = Get-View ServiceInstance
#Obtenemos el objeto de administracion de las licencias
    $LicenciaManager = Get-View $ServidorInstancia.Content.licenseManager $LicenciaManagerAsignacion = Get-View $LicenciaManager.licenseAssignmentManager
#Obtenemos las licencias
    $Licencias = $LicenciaManager.Licenses
#Tenemos que eleguir la licencia correspondiente al host
    $LicenciaServidor = $LicenciaManager.Licenses | where {$_.Name -eq $TipoLicenciaServidor}
#Obtenemos la clave de cada licencia
    $LicenciaServidorClave = $LicenciaServidor.LicenseKey
#Obtenemos el id del host
    $ServidorHostView = Get-VMHost $NombreServidor | Get-View$ServidorHostId = $ServidorHostView.Config.Host.Value
#Asignamos la licencia
    $Licencia = New-Object VMware.Vim.LicenseManagerLicenseInfo
    $Licencia.LicenseKey = $LicenciaServidorClave
    $ServidorLicencia = $LicenciaManagerAsignacion.UpdateAssignedLicense($ServidorHostId, $Licencia.LicenseKey,$null)
#Nos desconectamos del servidor vCenter
    Disconnect-VIServer -Server $vCenter -Confirm:$False
