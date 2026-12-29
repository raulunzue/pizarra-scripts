#!/usr/bin/env bash
# Mapeo de recursos en Proxmox: ponle nombre a tu gráfica y a tus carpetas
# Entrada: https://www.maquinasvirtuales.eu/pizarra/virtualizacion/48-mapeo-de-recursos-y-directorios-en-proxmox.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# En el nodo: gráficas y audio, con sus identificadores
lspci -nn | grep -Ei 'vga|3d controller|display controller|audio'
# En el nodo: mapeos creados en el clúster
pvesh get /cluster/mapping/pci
pvesh get /cluster/mapping/dir
# Dentro de la máquina Linux: montar la carpeta por el nombre del mapeo
sudo mount -t virtiofs compartida /mnt
# Deshacerlo, de nuevo en el nodo y con la máquina apagada (VMID es su número).
# Borra un mapeo solo si ninguna otra máquina lo usa.
qm set VMID -delete hostpci0,virtiofs0
pvesh delete /cluster/mapping/pci/gpu-nuc
pvesh delete /cluster/mapping/dir/compartida
