# Powershell: Scripts para generar contraseñas aleatorias
# Publicado en El Blog de Negu (2024-02-03): https://www.maquinasvirtuales.eu/powershell-scripts-para-generar-contrasenas-aleatorias/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

####################################
###
### EL BLOG DE NEGU - Script contraseña aleatoria con texto repetido
###
####################################
# Indicamos los caracteres a utilizar
$numeros = "0123456789"
# Dejamos una variable vacía para generar la contraseña
$password = ""
# Agregamos tantos números como decidamos, en el ejemplo 5
for ($i = 0; $i -lt 5; $i++) {
   # Elegir un carácter al azar de los posibles
   $n = Get-Random -InputObject $numeros.ToCharArray()
   # Añadir el carácter a la contraseña
   $password += $n
}
$texto = "ElBlogdeNegu*?"
$concatenartexto = $password + $texto
# Devolver la contraseña
return $concatenartexto
