# Configuración desatendida de servidor VMware ESXi con powershell (V)
# Publicado en El Blog de Negu (2013-01-26): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-v/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Creamos el segundo vSwitch

$vSwitch1 = New-VirtualSwitch -VMHost $ServidorHost -name vSwitch1 -confirm:$false
#Configuracion de seguridad
#esxcli network vswitch standard policy security set --allow-forged-transmits yes --allow-mac-change yes --allow-promiscuous no --vswitch-name vSwitch0

#Creamos los grupos de puertos
Get-VirtualSwitch -VMHost $ServidorHost -Name vSwitch1 | New-VirtualPortGroup -Name "VMWARE-Interna" | out-null

Get-VirtualSwitch -VMHost $ServidorHost -Name vSwitch0 | New-VirtualPortGroup -Name "BE01" -VLANID 101 | out-null
Get-VirtualSwitch -VMHost $ServidorHost -Name vSwitch0 | New-VirtualPortGroup -Name "BE02" -VLANID 102 | out-null

#Creamos un grpo de puertos de monitorizacion en modo promiscuo
Get-VirtualSwitch -VMHost $ServidorHost -Name vSwitch0 | New-VirtualPortGroup -Name "Monitorizacion" -VLANID 4095 | out-null
$GrupoPuertos = Get-VirtualPortGroup -VMHost $ServidorHost -Name "Monitorizacion"
$GrupoPuertosSpec = New-Object VMware.Vim.HostPortGroupSpec
$GrupoPuertosSpec.Name="Monitorizacion"
$GrupoPuertosSpec.VlanId=4095
$GrupoPuertosSpec.VswitchName="vSwitch0"
$GrupoPuertosSpec.Policy = New-Object VMware.Vim.HostNetworkPolicy
$GrupoPuertosSpec.policy.security = New-Object VMware.Vim.HostNetworkSecurityPolicy
$GrupoPuertosSpec.policy.security.allowPromiscuous = $true
$ServidorHostVista = get-view $ServidorHost
$ServidorHostconfig=$ServidorHostVista.configmanager
$ServidorHostsys=$ServidorHostconfig.networksystem
$ServidorHostsysvista=get-view $ServidorHostsys
$ServidorHostsysvista.UpdatePortGroup($GrupoPuertos.Name,$GrupoPuertosSpec)

#Creamos un grupo de puertos con tráfico limitado
Get-VirtualSwitch -VMHost $ServidorHost -Name vSwitch0 | New-VirtualPortGroup -Name "FE01" -VLANID 103 | out-null
$GrupoPuertos = Get-VirtualPortGroup -VMHost $ServidorHost -Name "FE01"
$GrupoPuertosSpec = New-Object VMware.Vim.HostPortGroupSpec
$GrupoPuertosSpec.Name="FE01"
$GrupoPuertosSpec.VlanId=103
$GrupoPuertosSpec.VswitchName="vSwitch0"
$GrupoPuertosSpec.Policy = New-Object VMware.Vim.HostNetworkPolicy
$GrupoPuertosSpec.policy.ShapingPolicy = New-Object VMware.Vim.HostNetworkTrafficShapingPolicy
$GrupoPuertosSpec.policy.ShapingPolicy.Enabled = $true
$GrupoPuertosSpec.policy.ShapingPolicy.AverageBandwidth = 100000000
$GrupoPuertosSpec.policy.ShapingPolicy.PeakBandwidth = 100000000
$GrupoPuertosSpec.policy.ShapingPolicy.BurstSize = 104857600
$ServidorHostVista = get-view $ServidorHost
$ServidorHostconfig=$ServidorHostVista.configmanager
$ServidorHostsys=$ServidorHostconfig.networksystem
$ServidorHostsysvista=get-view $ServidorHostsys
$ServidorHostsysvista.<wbr></wbr>UpdatePortGroup($GrupoPuertos.<wbr></wbr>Name,$GrupoPuertosSpec)
