# Powershell: Scripts para generar contraseñas aleatorias
# Publicado en El Blog de Negu (2024-02-03): https://www.maquinasvirtuales.eu/powershell-scripts-para-generar-contrasenas-aleatorias/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

####################################
###
### EL BLOG DE NEGU - Script contraseña aleatoria
###
####################################
# Indicamos los caracteres a utilizar
$caracter = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789!@#$%^&*()_+-=[]{}|;:,./<>?"
# Dejamos una variable vacía para generar la contraseña
$password = ""
# Agregamos caracteres X veces, en el ejemplo 10
for ($i = 0; $i -lt 10; $i++) {
   # Elegir un carácter al azar de los posibles
   $c = Get-Random -InputObject $caracter.ToCharArray()
   # Añadir el carácter a la contraseña
   $password += $c
}
# Devolver la contraseña
return $password
