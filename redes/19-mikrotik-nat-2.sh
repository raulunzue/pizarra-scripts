#!/usr/bin/env bash
# MikroTik: dar internet a un equipo detrás del router (NAT)
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/19-mikrotik-nat.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# ¿Sale el router? Debe haber una ruta 0.0.0.0/0 y responder el ping
/ip/route/print
/ping 9.9.9.9 count=3

# La regla
/ip/firewall/nat/add chain=srcnat out-interface=ether1 action=masquerade comment="salida-internet"
/ip/firewall/nat/print
