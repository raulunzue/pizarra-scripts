# Powershell: Cargar listado de usuarios a Grupo de Directorio Activo
# Publicado en El Blog de Negu (2020-11-07): https://www.maquinasvirtuales.eu/powershell-cargar-listado-de-usuarios-a-grupo-de-directorio-activo/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

##########################################
## RAUL UNZUE - ELBLOGDENEGU
## CARGAR USUARIOS A GRUPOS DE DIRECTORIO ACTIVO
##########################################

Import-Csv "C:\Users\elblogdenegu\Desktop\usuariosad.csv" -Delimiter ';' |

ForEach-Object { 
Add-ADGroupMember `
-Identity $_.GrupoAD `
-Members $_.Usuario
}
