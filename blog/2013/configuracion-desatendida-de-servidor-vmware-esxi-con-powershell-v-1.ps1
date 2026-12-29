# Configuración desatendida de servidor VMware ESXi con powershell (V)
# Publicado en El Blog de Negu (2013-01-26): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-v/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

    $hostview = get-view $ServidorHost.Id
    $storageSystem = get-view $hostView.ConfigManager.StorageSystem

    $policy = new-object VMware.Vim.HostMultipathInfoLogicalUnitPolicy
    $policy.policy = "rr"
    $storageSystem.StorageDeviceInfo.MultipathInfo.lun |
        where { $_.Path.length -gt 1 } |
        foreach { $storageSystem.SetMultipathLunPolicy($_.ID, $policy) }
