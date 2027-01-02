#!/usr/bin/env bash
# MikroTik: dar internet a un equipo detrás del router (NAT)
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/19-mikrotik-nat.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

ip link set dev ens18 up
ip addr add 192.168.88.10/24 dev ens18
ip route                    # no debe haber otra ruta por defecto
ip route add default via 192.168.88.1
ping -c 3 192.168.88.1      # responde el router
ping -c 3 -W 2 9.9.9.9      # sin NAT: 100% packet loss
