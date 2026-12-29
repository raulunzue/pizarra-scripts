#!/usr/bin/env bash
# Snapshots: tu botón de deshacer (y por qué no son copias de seguridad)
# Entrada: https://www.maquinasvirtuales.eu/pizarra/virtualizacion/05-snapshots-no-son-backups.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# KVM/libvirt: crear un snapshot, listarlo, volver a él y borrarlo
virsh snapshot-create-as vm-lab antes-update --description "antes de actualizar"
virsh snapshot-list vm-lab
virsh snapshot-revert vm-lab antes-update     # volver atrás (pierdes lo posterior)
virsh snapshot-delete vm-lab antes-update     # borrar (te quedas como estás)

# Ver una cadena de discos qcow2 (base ← overlay ← overlay…)
qemu-img info --backing-chain disco-actual.qcow2
