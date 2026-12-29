# VMware PowerCLI: Trabajando con Clusters II
# Publicado en El Blog de Negu (2013-08-15): https://www.maquinasvirtuales.eu/vmware-powercli-trabajando-con-clusters-ii/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#En este caso indicamos el número de servidores y también el tamaño del slot si lo necesitamos
$ClusterspecEx.DasConfig.admissionControlPolicy = New-Object VMware.Vim.ClusterFailoverLevelAdmissionControlPolicy
$ClusterspecEx.DasConfig.admissionControlPolicy.failoverLevel = 2
$ClusterspecEx.DasConfig.admissionControlPolicy.SlotPolicy = New-Object VMware.Vim.ClusterFixedSizeSlotPolicy
$ClusterspecEx.DasConfig.admissionControlPolicy.SlotPolicy.cpu = 200
$ClusterspecEx.DasConfig.admissionControlPolicy.SlotPolicy.memory = 512
