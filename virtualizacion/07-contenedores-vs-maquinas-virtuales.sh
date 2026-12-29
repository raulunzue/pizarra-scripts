#!/usr/bin/env bash
# Contenedores frente a máquinas virtuales: primos, no gemelos
# Entrada: https://www.maquinasvirtuales.eu/pizarra/virtualizacion/07-contenedores-vs-maquinas-virtuales.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# El kernel es el mismo: compara la salida dentro y fuera del contenedor
uname -r
docker run --rm alpine uname -r

# Dentro del contenedor, tu proceso es el PID 1 (namespace pid propio)
docker run --rm alpine ps

# Namespaces activos en el anfitrión
lsns
