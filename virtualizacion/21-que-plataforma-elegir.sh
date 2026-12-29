#!/usr/bin/env bash
# ¿Qué plataforma de virtualización elijo?
# Entrada: https://www.maquinasvirtuales.eu/pizarra/virtualizacion/21-que-plataforma-elegir.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# En Proxmox VE, para listar las máquinas virtuales (VM)
qm list

# En VMware ESXi, para ver el estado de las máquinas virtuales
esxcli vm process list

# En Citrix Hypervisor / XCP-ng, para ver las máquinas virtuales
xe vm-list

# En Windows PowerShell (para Hyper-V), para listar las VMs
Get-VM
