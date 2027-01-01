#!/usr/bin/env bash
# Acabas de instalar Ubuntu: lo primero que hay que hacer
# Entrada: https://www.maquinasvirtuales.eu/pizarra/linux/12-despues-de-instalar-ubuntu.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

sudo apt update                    # descarga la lista de novedades; no instala nada
apt list --upgradable | cat        # qué se puede actualizar
sudo apt upgrade                   # lo instala; pregunta antes (s)
sudo apt autoremove                # quita lo que ya no hace falta: lee la lista antes de aceptar
sudo apt install htop curl git     # lo básico
htop                               # qué está haciendo el equipo; se sale con q
