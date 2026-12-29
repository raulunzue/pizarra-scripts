#! /bin/sh
# Script linux para revisar usuarios conectados
# Publicado en El Blog de Negu (2013-11-21): https://www.maquinasvirtuales.eu/script-linux-para-revisar-usuarios-conectados/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.


# Descubrimos la cantidad de usuarios conectados 
uconn=`who | wc -l | sed 's/^ *//g'`
# Cantidad de usuarios reales 
ureal=`who | cut -f1 -d ' ' | sort -u | wc -l | sed 's/^ *//g'`  

# Mostramos en pantalla todos los usuarios con el numero de veces que estan conectados
who | cut -f1 -d ' ' | uniq -c | sort | sed 's/^ *//g'

echo "connected: $uconn"
echo "reales   : $ureal"
