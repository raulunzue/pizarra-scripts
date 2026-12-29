#!/usr/bin/env bash
# VPN: un túnel privado por una red que no es tuya
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/10-vpn.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# ¿Hay interfaz de túnel? (wg0, tun0…)
ip -br addr show

# ¿Por dónde saldría un paquete hacia una IP de la red remota? Debe indicar la interfaz del túnel
ip route get 10.0.0.5

# Con WireGuard: pares conectados y último saludo
sudo wg show
