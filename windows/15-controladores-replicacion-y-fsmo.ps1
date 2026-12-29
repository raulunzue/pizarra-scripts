# Controladores de dominio, replicación, sitios y roles FSMO
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/15-controladores-replicacion-y-fsmo.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

# Quién tiene cada rol FSMO
netdom query fsmo
Get-ADDomain | Select-Object PDCEmulator, RIDMaster, InfrastructureMaster
Get-ADForest | Select-Object SchemaMaster, DomainNamingMaster

# Estado de la replicación: resumen y detalle de un controlador
repadmin /replsummary
repadmin /showrepl DC01
