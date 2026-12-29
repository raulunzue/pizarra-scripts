# Gestionar la red de máquinas virtuales con VMwarePowerCli
# Publicado en El Blog de Negu (2013-06-13): https://www.maquinasvirtuales.eu/gestionar-la-red-de-maquinas-virtuales-con-vmware-powercli/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

PowerCLI C:\> Get-NetworkAdapter windows2008 

Name                 Type       NetworkName  MacAddress         WakeOnLan 
                                                                  Enabled 
----                 ----       -----------  ----------         --------- 
Network adapter 1    e1000      VMWARE-In... 00:50:56:8f:70:67      False 

PowerCLI C:\> Get-NetworkAdapter windows2008 | fl 

MacAddress       : 00:50:56:8f:70:67 
WakeOnLanEnabled : False 
NetworkName      : VMWARE-Interna 
Type             : e1000 
ParentId         : VirtualMachine-vm-1182 
Parent           : WINDOWS2008 
Uid              : /VIServer=localdomain\usuario@vcenter01.localdomain.local:443/VirtualMachine=VirtualMachine-vm-1182/NetworkAdapter= 
                   4000/ 
ConnectionState  : Connected, GuestControl, StartConnected 
ExtensionData    : VMware.Vim.VirtualE1000 
Id               : VirtualMachine-vm-1182/4000 
Name             : Network adapter 1
