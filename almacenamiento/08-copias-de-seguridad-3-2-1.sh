#!/usr/bin/env bash
# Copias de seguridad: la regla 3-2-1 y más allá
# Entrada: https://www.maquinasvirtuales.eu/pizarra/almacenamiento/08-copias-de-seguridad-3-2-1.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Comprobar el estado de salud de tus discos antes de confiar en ellos
sudo smartctl -a /dev/sda  # Mira los datos SMART para ver si el disco está muriendo

# Ver cuánto espacio te queda realmente para tus backups
df -h

# Si usas ZFS, mira el estado de tus pools y snapshots
zpool status
