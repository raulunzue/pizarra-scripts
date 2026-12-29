# Powershell: Cargar datos en campo de Directorio Activo
# Publicado en El Blog de Negu (2020-07-29): https://www.maquinasvirtuales.eu/powershell-cargar-datos-en-campo-de-directorio-activo/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

# PARA UN USUARIO CONCRETO Y SU VALOR
$usuario = "elblogdenegu"
$usuariocampo = "TEST01"
# Para agregar el dato
get-aduser $usuario | set-aduser -Add @{campooculto=$usuariocampo} 
# Para modificar el dato
get-aduser $usuario | set-aduser -Replace @{campooculto=$usuariocampo}
