#!/usr/bin/env bash
# Plantillas y clonado: 50 VMs en lo que tardas en hacer un café
# Entrada: https://www.maquinasvirtuales.eu/pizarra/virtualizacion/09-plantillas-y-clonado.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Limpiar una imagen apagada (machine-id, claves SSH, logs, historial…)
virt-sysprep -d plantilla-web

# Clon completo con libvirt
virt-clone --original plantilla-web --name web01 --auto-clone

# Clon enlazado a mano: disco qcow2 que se apoya en el de la plantilla
qemu-img create -f qcow2 -b plantilla-web.qcow2 -F qcow2 web02.qcow2
