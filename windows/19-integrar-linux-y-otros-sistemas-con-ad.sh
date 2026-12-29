#!/usr/bin/env bash
# Integrar Linux y otros sistemas con Active Directory
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/19-integrar-linux-y-otros-sistemas-con-ad.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Consultar: ¿encuentra el dominio y qué necesita? (no cambia nada)
realm discover empresa.local

# CAMBIA: une el equipo al dominio con una cuenta que pueda unir equipos
sudo realm join --user=adm.ana empresa.local

# Comprobar que el equipo está unido y la configuración aplicada
realm list
