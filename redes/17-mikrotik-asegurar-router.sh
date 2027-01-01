#!/usr/bin/env bash
# Asegurar un MikroTik: los primeros 10 minutos
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/17-mikrotik-asegurar-router.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Solo si no existe la lista (cambia ether2 por tu interfaz de red local)
/interface/list/add name=LAN
/interface/list/member/add list=LAN interface=ether2

/tool/mac-server/set allowed-interface-list=LAN
/tool/mac-server/mac-winbox/set allowed-interface-list=LAN
/ip/neighbor/discovery-settings/set discover-interface-list=LAN
