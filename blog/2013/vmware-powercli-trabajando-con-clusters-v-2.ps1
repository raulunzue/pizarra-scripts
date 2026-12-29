# VMware PowerCLI: Trabajando con Clusters V
# Publicado en El Blog de Negu (2013-08-22): https://www.maquinasvirtuales.eu/vmware-powercli-trabajando-con-clusters-v/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

$ClusterspecEx = New-Object VMware.Vim.ClusterConfigSpecEx
$ClusterspecEx.groupspec = New-Object VMware.Vim.ClusterGroupSpec[](1)
$ClusterspecEx.groupspec[0] = New-Object VMware.Vim.ClusterGroupSpec
$ClusterspecEx.groupspec[0].operation = "add"
$ClusterspecEx.groupspec[0].info = New-Object VMware.Vim.ClusterHostGroup
$ClusterspecEx.groupspec[0].info.Name = "GrupoHost01"
