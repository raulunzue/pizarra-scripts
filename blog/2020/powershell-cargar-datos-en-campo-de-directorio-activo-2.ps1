# Powershell: Cargar datos en campo de Directorio Activo
# Publicado en El Blog de Negu (2020-07-29): https://www.maquinasvirtuales.eu/powershell-cargar-datos-en-campo-de-directorio-activo/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

# PARA UN LISTADO DE USUARIOS Y VALORES
$user = Get-Content -Path C:\Users\elblogdenegu\Desktop\user.txt
$usuariocampo = Get-Content -Path C:\Users\elblogdenegu\Desktop\usuarioscampo.txt

for ($i = 0; $i -lt $user.Count; $i++)
{
    $usuarioAD = $user[$i]
    $usuariocampooculto = $usuariocampo[$i]
    # HACEMOS LA MODIFICACION
    Get-ADUser $usuarioAD | Set-ADUser -Replace @{usuariocampo=$usuariocampooculto} 
    # LOG DE LA INSERCION
    $hora = get-date -format HH:mm:ss
    "{0},{1},{2}" -f $hora,$usuarioAD,$usuariocampooculto | Out-File -FilePath C:\Users\elblogdenegu\Desktop\prueba.log -Append
}
