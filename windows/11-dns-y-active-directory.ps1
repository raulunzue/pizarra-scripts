# DNS y Active Directory: sin DNS no hay dominio
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/11-dns-y-active-directory.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

# ¿Qué DNS está usando cada tarjeta de red?
Get-DnsClientServerAddress -AddressFamily IPv4

# ¿Responde el DNS con los controladores del dominio?
Resolve-DnsName -Name _ldap._tcp.dc._msdcs.empresa.local -Type SRV

# ¿Qué controlador de dominio encuentra este equipo?
nltest /dsgetdc:empresa.local
