#!/usr/bin/env bash
# DNS: la agenda de contactos de internet
# Entrada: https://www.maquinasvirtuales.eu/pizarra/redes/04-dns.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Pregunta el registro A (respuesta, TTL y servidor que contestó)
dig www.wikipedia.org

# Otros tipos de registro y respuesta corta
dig +short MX wikipedia.org
dig +short AAAA www.wikipedia.org

# Sigue la cadena entera desde la raíz
dig +trace www.wikipedia.org
