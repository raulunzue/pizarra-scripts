#!/usr/bin/env bash
# MikroTik sin router: instala RouterOS en Proxmox o VirtualBox
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/16-mikrotik-en-proxmox.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

curl -LO https://download.mikrotik.com/routeros/7.25.3/chr-7.25.3.img.zip
unzip chr-7.25.3.img.zip
qm create 200 --name chr --memory 512 --cores 1 --ostype l26 --scsihw virtio-scsi-pci \
  --net0 virtio,bridge=vmbr0 --net1 virtio,bridge=vmbr0,tag=999
qm set 200 --scsi0 local-lvm:0,import-from=$PWD/chr-7.25.3.img
qm set 200 --boot order=scsi0
qm start 200
