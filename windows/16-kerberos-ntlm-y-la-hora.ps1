# Kerberos, NTLM y la hora: por qué el reloj manda en un dominio
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/16-kerberos-ntlm-y-la-hora.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

# ¿De dónde toma la hora este equipo y cuándo se sincronizó por última vez?
w32tm /query /source
w32tm /query /status

# Desfase de los controladores de dominio respecto a este equipo
w32tm /monitor /domain:empresa.local

# Tickets de Kerberos de la sesión actual (servicio, caducidad, cifrado)
klist
