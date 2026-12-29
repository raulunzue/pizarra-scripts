#!/usr/bin/env bash
# Qué es un contenedor: tu aplicación con todo lo que necesita, en una caja
# Entrada: https://www.maquinasvirtuales.eu/pizarra/virtualizacion/22-que-es-un-contenedor.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Ver qué contenedores están corriendo ahora mismo
docker ps

# Arrancar un contenedor desde una imagen (ejemplo con nginx)
docker run -d --name mi-servidor nginx
# -d significa "detached", para que corra en segundo plano
# --name le pone un nombre para no usar el ID aleatorio

# Detener el contenedor que acabamos de crear
docker stop mi-servidor

# Borrar el contenedor para limpiar
docker rm mi-servidor
