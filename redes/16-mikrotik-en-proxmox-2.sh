#!/usr/bin/env bash
# MikroTik sin router: instala RouterOS en Proxmox o VirtualBox
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/16-mikrotik-en-proxmox.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Ver la dirección que ha recibido ether1 (CHR ya trae el cliente DHCP)
/ip/dhcp-client/print

# Nombrar los puertos
/interface/ethernet/set ether1 comment="internet"
/interface/ethernet/set ether2 comment="laboratorio"

# Dirección del router en la red de prácticas
/ip/address/add address=192.168.88.1/24 interface=ether2
/ip/address/print

# Comprobar la conexión y la resolución de nombres
/ping 8.8.8.8 count=3
:put [:resolve "mikrotik.com"]

# Apagar bien antes de hacer una instantánea
/system/shutdown
