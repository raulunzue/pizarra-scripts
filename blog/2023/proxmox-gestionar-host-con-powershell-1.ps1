# Proxmox: Gestionar host con Powershell
# Publicado en El Blog de Negu (2023-12-08): https://www.maquinasvirtuales.eu/proxmox-gestionar-host-con-powershell/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

PS /Users/elblogdenegu> Get-PveVm

status    : running
uptime    : 3073
vmid      : 100
maxcpu    : 4
maxdisk   : 64424509440
netout    : 304204
netin     : 2790467
cpu       : 0,0257794298186297
template  : 0
maxmem    : 6442450944
type      : qemu
disk      : 0
mem       : 3542527370
diskread  : 125391890
id        : qemu/100
name      : PFSENSE01
node      : pve1
diskwrite : 695926784

vmid      : 101
maxdisk   : 68719476736
maxcpu    : 4
uptime    : 0
status    : stopped
cpu       : 0
netin     : 0
netout    : 0
disk      : 0
template  : 0
type      : qemu
maxmem    : 6442450944
diskwrite : 0
name      : OPENSENSE
node      : pve1
id        : qemu/101
diskread  : 0
mem       : 0
