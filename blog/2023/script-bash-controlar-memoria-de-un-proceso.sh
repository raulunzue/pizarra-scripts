#!/bin/bash
# Script Bash: Controlar memoria de un proceso
# Publicado en El Blog de Negu (2023-01-09): https://www.maquinasvirtuales.eu/script-bash-controlar-memoria-de-un-proceso/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.


i=$1
PROCESOS=$(ps -o pid,user,%mem,command ax | grep $i | head -n1 | awk '{printf $1 ":" $2 ":" $4}')

PID=$(echo $PROCESOS | cut -d: -f1)
OWNER=$(echo $PROCESOS | cut -d: -f2)
COMMAND=$(echo $PROCESOS | cut -d: -f3,4)
MEMORY=$(pmap $PID | tail -n1 | awk '{printf $2}')

MEMORY=$(echo $MEMORY | tr -d "K")
MEMORY=$(echo "scale=4; $MEMORY/1024" | bc)
MEMORY=$(echo "$MEMORY MB")

echo ""
echo "PROCESO ID o PID: $PID"
echo "USUARIO: $OWNER"
echo "COMANDO: $COMMAND"
echo "MEMORIA UTILIZADA: $MEMORY"
echo ""
