#!/usr/bin/env bash
# virtio: por qué tus VMs vuelan con los drivers adecuados
# Entrada: https://www.maquinasvirtuales.eu/pizarra/virtualizacion/11-virtio-y-paravirtualizacion.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Dentro de una VM Linux: ¿qué dispositivos virtio tengo y qué driver usan?
lspci -nnk | grep -i -A2 virtio

# ¿Mi disco es virtio? (los discos virtio-blk aparecen como /dev/vdX)
lsblk -o NAME,SIZE,TRAN,MODEL

# En el anfitrión KVM: modelo de red y de disco de una VM
virsh dumpxml vm-lab | grep -E "model type|target dev|bus="
