# Proxmox: Gestionar host con Powershell
# Publicado en El Blog de Negu (2023-12-08): https://www.maquinasvirtuales.eu/proxmox-gestionar-host-con-powershell/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

PS /Users/elblogdenegu> Get-PveVm -VmIdOrName 101

diskwrite : 0
name      : OPENSENSE
node      : pve1
id        : qemu/101
diskread  : 0
mem       : 0
disk      : 0
type      : qemu
maxmem    : 6442450944
template  : 0
cpu       : 0
netin     : 0
netout    : 0
maxdisk   : 68719476736
maxcpu    : 4
vmid      : 101
uptime    : 0
status    : stopped
