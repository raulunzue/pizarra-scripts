#!/usr/bin/env bash
# Raspberry Pi: de la caja a tu primer proyecto
# Entrada: https://www.maquinasvirtuales.eu/pizarra/dispositivos/01-raspberry-pi.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# En tu ordenador: crea un par de claves
ssh-keygen -t ed25519
# Copia la pública a la Raspberry
ssh-copy-id -i ~/.ssh/id_ed25519.pub usuario@mi-raspberry

# Comprueba, en otra terminal, que entra con la clave (sin cerrar la primera sesión)
ssh -o PreferredAuthentications=publickey usuario@mi-raspberry
