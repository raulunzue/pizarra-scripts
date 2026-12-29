# Usuarios, grupos y unidades organizativas: ordenar el directorio
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/12-usuarios-grupos-y-unidades-organizativas.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

# OU del dominio con su ruta completa
Get-ADOrganizationalUnit -Filter * | Select-Object Name, DistinguishedName

# Miembros de un grupo, incluidos los que entran a través de grupos anidados
Get-ADGroupMember -Identity "DL_Facturas_M" -Recursive | Select-Object Name, ObjectClass

# ¿A qué grupos pertenece una persona?
Get-ADPrincipalGroupMembership -Identity ana | Select-Object Name
