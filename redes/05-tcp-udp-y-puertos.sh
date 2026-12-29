#!/usr/bin/env bash
# TCP, UDP y puertos: cartas certificadas y postales
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/05-tcp-udp-y-puertos.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Qué escucha tu equipo: TCP (-t), UDP (-u), solo escuchando (-l), en números (-n)
ss -tuln

# Lo mismo con el programa dueño de cada puerto (con sudo los ves todos)
sudo ss -tulnp

# Conexiones TCP establecidas ahora mismo
ss -tn state established
