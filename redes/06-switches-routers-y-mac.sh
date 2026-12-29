#!/usr/bin/env bash
# Switch, router y direcciones MAC: quién reparte qué
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/06-switches-routers-y-mac.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Tu caché ARP / vecinos IPv6: IP, MAC y estado (REACHABLE, STALE…)
ip neigh show

# Tu tabla de rutas: la red local y la ruta por defecto ("default via")
ip route show

# Qué ruta y qué interfaz usaría tu equipo para llegar a una IP concreta
ip route get 203.0.113.10
