# VMware: Crear port groups mediante Powershell
# Publicado en El Blog de Negu (2020-02-13): https://www.maquinasvirtuales.eu/vmware-crear-port-groups-mediante-powershell/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#############################
### 
### CREAR PORT GROUPS VMWARE
### 
### Autor: Raúl Unzué - EL BLOG DE NEGU
### version: 0.1
### 
### 
### Parametros: vCenter, Servidor_ESXi, vSwitch_Name, PortGroup_Name, PortGroup_vlanid
###
###

#############################

#Instalamos Snapin VMware si no lo tenemos 
#Install-Module -Name VMware.PowerCLI -Scope CurrentUser -Force

## Obtenemos el nombre del servidor
param( [string] $vCenter, [string] $Servidor_ESXi, [string] $vSwitch_Name, [string] $PortGroup_Nombre, [string] $PortGroup_vlanid)

if (($vCenter -eq "") -or ($Servidor_ESXi -eq "") -or($vSwitch_Name -eq "") -or($PortGroup_Nombre -eq "") -or ($PortGroup_vlanid -eq "")){
	Write-Host
	Write-Host
	Write-Host "Debes introducir el correctamente los parametros necesarios"
	Write-Host " powershell.exe crear_port_groups.ps1 vCenter Servidor_ESXi vSwitch_Name PortGroup_Nombre PortGroup_vlanid"
	Write-Host
	Write-Host
	exit
}
## Variable que determina si ya existe el PortGroup, en cuyo caso no lo intentamos crear
$Existe_PG=$FALSE

## Nos conectamos al servidor vCenter
$vCenter_Con = Connect-VIServer -Server $vCenter

## Obtenemos el servidor host ESXi
#$ServidorESXi = Get-VMHost $Servidor_ESXi

## Obtenemos el switch virtual por defecto
$Servidor_ESXi_vs = Get-VirtualSwitch -VMHost $Servidor_ESXi -Name $vSwitch_Name

## Comprobamos si existe ese port group
Get-VirtualPortGroup -VirtualSwitch $Servidor_ESXi_vs | ?{$_.Name -eq $PortGroup_Nombre} | %{$Existe_PG=$TRUE}

## Si no existe el PortGroup con ese nombre lo creamos
if (!$Existe_PG) {
## Creamos el grupo de Puertos
#New-VirtualPortGroup -Name $PortGroup_Nombre -VirtualSwitch $Servidor_ESXi_vs0 -VLanId $PortGroup_vlanid -WhatIf
New-VirtualPortGroup -Name $PortGroup_Nombre -VirtualSwitch $Servidor_ESXi_vs -VLanId $PortGroup_vlanid
Write-Host "Creado el Grupo de Puertos $PortGroup_Nombre en el switch $Servidor_ESXi_vs del servidor $Servidor_ESXi" -ForegroundColor Green
}
elseif ($Existe_PG) {
Write-Host "Ya existe el Grupo de Puertos $PortGroup_Nombre en el switch $Servidor_ESXi_vs del servidor $Servidor_ESXi" -ForegroundColor Cyan
}

## Nos desconectamos del servidor vCenter
##DisConnect-VIServer -Server $DefaultVIServer
