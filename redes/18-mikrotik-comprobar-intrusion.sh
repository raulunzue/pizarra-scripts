#!/usr/bin/env bash
# ¿Han entrado en tu MikroTik? Qué revisar
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/18-mikrotik-comprobar-intrusion.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Quién puede entrar y quién está dentro
/user/print
/user/active/print
/ppp/secret/print

# Lo que se ejecuta solo
/system/scheduler/print
/system/script/print

# Ficheros que no reconozcas
/file/print

# Puertas y desvíos
/ip/service/print
/ip/socks/print
/ip/proxy/print
/ip/firewall/filter/print
/ip/firewall/nat/print

# Túneles e interfaces que no creaste
/interface/print

# DNS cambiado y registro
/ip/dns/print
/log/print
