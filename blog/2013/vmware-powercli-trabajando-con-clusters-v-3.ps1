# VMware PowerCLI: Trabajando con Clusters V
# Publicado en El Blog de Negu (2013-08-22): https://www.maquinasvirtuales.eu/vmware-powercli-trabajando-con-clusters-v/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

$ClusterspecEx.rulesSpec[0].info = New-Object VMware.Vim.ClusterVmHostRuleInfo
$ClusterspecEx.rulesSpec[0].info.affineHostGroupName = "GrupoHost01"
$ClusterspecEx.rulesSpec[0].info.antiAffineHostGroupName = "GrupoHost01"
$ClusterspecEx.rulesSpec[0].info.vmGroupName = "GrupoVM01"
$ClusterspecEx.rulesSpec[0].info.mandatory = $false (Should)
$ClusterspecEx.rulesSpec[0].info.mandatory = $true
$ClusterspecEx.rulesSpec[0].info.enabled = $true
$ClusterspecEx.rulesSpec[0].info.name = "Regla03"
