# Powershell: Contar palabras en Word
# Publicado en El Blog de Negu (2021-02-04): https://www.maquinasvirtuales.eu/powershell-contar-palabras-en-word/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

###########################
## Raúl Unzué
## Contar palabras en Word
###########################

# Carga de variables
$intDocs = $intWords = $null
$path = 'C:\Users\elblogdenegu\Documents'
$word = New-Object -ComObject word.application
$word.visible = $false

# Procesar datos
Get-ChildItem -Path $path -include *.doc,*.docx -Recurse |
ForEach-Object {
    “Procesando el documento $($_.fullname)”
    $fichero = $word.documents.open($_.fullname)
    $intWords += $fichero.words.count
    $intDocs ++
    $fichero.close() | out-null
}

# Resultado
$word.quit()
$word = $null
[gc]::collect()
[gc]::WaitForPendingFinalizers()
“Encontrados $intDocs documentos en la ruta $path
Contienen un total de $intWords palabras.”
