# Gestionar la red de máquinas virtuales con VMwarePowerCli
# Publicado en El Blog de Negu (2013-06-13): https://www.maquinasvirtuales.eu/gestionar-la-red-de-maquinas-virtuales-con-vmware-powercli/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

PowerCLI C:\> (Get-NetworkAdapter windows2008).ExtensionData

AddressType      : assigned
MacAddress       : 00:50:56:8f:70:67
WakeOnLanEnabled : False
Key              : 4000
DeviceInfo       : VMware.Vim.Description
Backing          : VMware.Vim.VirtualEthernetCardNetworkBackingInfo
Connectable      : VMware.Vim.VirtualDeviceConnectInfo
SlotInfo         : VMware.Vim.VirtualDevicePciBusSlotInfo
ControllerKey    : 100
UnitNumber       : 7
DynamicType      :
DynamicProperty  :
