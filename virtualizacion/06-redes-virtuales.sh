#!/usr/bin/env bash
# Redes virtuales: switches, VLANs y NAT dentro del hipervisor
# Entrada: https://www.maquinasvirtuales.eu/pizarra/virtualizacion/06-redes-virtuales.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Ver los puentes y qué interfaces (taps de VMs incluidas) cuelgan de cada uno
bridge link show

# Redes virtuales de libvirt y concesiones DHCP de la red NAT por defecto
virsh net-list --all
virsh net-dhcp-leases default

# VLANs asignadas a cada puerto de un puente con VLANs
bridge vlan show
