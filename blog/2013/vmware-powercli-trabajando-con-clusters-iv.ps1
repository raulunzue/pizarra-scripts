# VMware PowerCLI: Trabajando con Clusters IV
# Publicado en El Blog de Negu (2013-08-20): https://www.maquinasvirtuales.eu/vmware-powercli-trabajando-con-clusters-iv/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

$ClusterspecEx.dasVmConfigSpec[0].info.dasSettings.vmToolsMonitoringSettings = New-Object VMware.VIM.ClusterVmToolsMonitoringSettings
$ClusterspecEx.dasVmConfigSpec[0].info.dasSettings.vmToolsMonitoringSettings.enabled = $true
$ClusterspecEx.dasVmConfigSpec[0].info.dasSettings.vmToolsMonitoringSettings.vmMonitoring = "vmMonitoringOnly"
$ClusterspecEx.dasVmConfigSpec[0].info.dasSettings.vmToolsMonitoringSettings.clusterSettings = $false
$ClusterspecEx.dasVmConfigSpec[0].info.dasSettings.vmToolsMonitoringSettings.failureInterval = 60
$ClusterspecEx.dasVmConfigSpec[0].info.dasSettings.vmToolsMonitoringSettings.minUpTime = 240
$ClusterspecEx.dasVmConfigSpec[0].info.dasSettings.vmToolsMonitoringSettings.maxFailures = 3
$ClusterspecEx.dasVmConfigSpec[0].info.dasSettings.vmToolsMonitoringSettings.maxFailureWindow = 86400
