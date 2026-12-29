#! /bin/bash
# Configurar NOIP (Dynamic DNS) en Raspberry Pi
# Publicado en El Blog de Negu (2014-05-16): https://www.maquinasvirtuales.eu/configurar-noip-dynamic-dns-en-raspberry-pi/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

 ### BEGIN INIT INFO
 # Provides: elblogdenegu
 # Required-Start: $syslog
 # Required-Stop: $syslog
 # Default-Start: 2 3 4 5
 # Default-Stop: 0 1 6
 # Short-Description: blabla
 # Description: Noip para elblogdenegu
 #
 ### END INIT INFO
 sudo /usr/local/bin/noip2
