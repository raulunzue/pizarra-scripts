#!/usr/bin/env bash
# Redes en Linux: ip, ss y compañía
# Entrada: https://www.maquinasvirtuales.eu/pizarra/linux/07-redes-en-linux.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Ver el estado de las interfaces de red
ip addr show

# Ver la tabla de rutas para saber cuál es tu puerta de enlace (gateway)
ip route show

# Ver qué puertos están escuchando conexiones
ss -tuln

# Consultar la IP de un dominio para probar el DNS
dig google.com
