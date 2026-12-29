# Gestionar la red de máquinas virtuales con VMwarePowerCli
# Publicado en El Blog de Negu (2013-06-13): https://www.maquinasvirtuales.eu/gestionar-la-red-de-maquinas-virtuales-con-vmware-powercli/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

PowerCLI C:\> Get-VMGuestNetworkInterface -VM Windows2008 -GuestUser Administrat
or -GuestPassword Passw0rd

VM              Name                      IP              IPPolicy   SubnetMask
--              ----                      --              --------   ----------
WINDOWS2008     Local Area Connection     192.168.0.11    Dhcp       255.255...

PowerCLI C:\> (Get-VMGuestNetworkInterface -VM Windows2008 -GuestUser Administra
tor -GuestPassword Passw0rd) | fl

VMId             : VirtualMachine-vm-1182
VM               : WINDOWS2008
NetworkAdapter   : Network adapter 1
SubnetMask       : 255.255.0.0
NicId            : VirtualMachine-vm-1182/4000
NetworkAdapterId : VirtualMachine-vm-1182/4000
Name             : Local Area Connection
IPPolicy         : static
Ip               : 192.168.0.11
Dns              : 192.168.1.2
DefaultGateway   : 192.168.0.1
Description      : Intel(R) PRO/1000 MT Network Connection
Mac              : 00-50-56-8F-70-67
RouteInterfaceId : 12
Uid              : /VIServer=localdomain\user@vcenter01.localdomain.local:443/VMGuestNetworkInterface=VirtualMachine-vm-1182-Local
                   Area Connection/
