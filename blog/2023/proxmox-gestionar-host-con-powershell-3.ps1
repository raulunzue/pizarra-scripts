# Proxmox: Gestionar host con Powershell
# Publicado en El Blog de Negu (2023-12-08): https://www.maquinasvirtuales.eu/proxmox-gestionar-host-con-powershell/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

PS /Users/elblogdenegu> Get-PveVm -VmIdOrName 101  

disk      : 0
type      : qemu
maxmem    : 6442450944
template  : 0
diskwrite : 7548928
node      : pve1
name      : OPENSENSE
id        : qemu/101
diskread  : 76215180
mem       : 934653027
maxdisk   : 68719476736
maxcpu    : 4
vmid      : 101
uptime    : 46
status    : running
cpu       : 0,0174360140320189
netin     : 539
netout    : 1410
