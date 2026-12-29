# AIOps con Ollama: Detección de ataques en tiempo real
# Publicado en El Blog de Negu (2026-04-06): https://www.maquinasvirtuales.eu/aiops-con-ollama-deteccion-de-ataques-en-tiempo-real/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

$entrypoint = @'
#!/bin/bash

# Limpiar archivos de PID previos si existen
rm -f /var/run/rsyslogd.pid

# Arrancar rsyslog en segundo plano
/usr/sbin/rsyslogd

# Darle un segundo para que cree el socket /dev/log
sleep 1

# Arrancar SSH en primer plano
echo "Servidor listo para recibir ataques..."
/usr/sbin/sshd -D
'@
