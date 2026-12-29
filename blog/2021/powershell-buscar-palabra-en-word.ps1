# Powershell: Buscar palabra en Word
# Publicado en El Blog de Negu (2021-02-04): https://www.maquinasvirtuales.eu/powershell-buscar-palabra-en-word/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#############################
## Raúl Unzué
## Buscar una palabra en Word
#############################

# Cargamos variables
$word = New-Object -ComObject Word.Application
$source = 'C:\Users\elblogdenegu\Documents'

# Procesamos los datos
$docs = Get-ChildItem -Path $source | Where-Object {$_.Name -match '.doc'}
foreach ($doc in $docs) {
    if ($word.Documents.Open($doc.FullName).Content.Find.Execute('PALABRA')) {
        Write-Host "$doc contiene la palabra 'PALABRA'"
    }
    $word.Application.ActiveDocument.Close()
}
