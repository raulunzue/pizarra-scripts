# Powershell: Script buscar palabras en el nombre de una GPOs
# Publicado en El Blog de Negu (2020-04-18): https://www.maquinasvirtuales.eu/powershell-script-buscar-palabras-en-el-nombre-de-una-gpos/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

# Palabra que buscamos

$texto = Read-Host -Prompt "Introduce la palabra a buscar"

# Establecer el dominio para buscar las GPOs

$NombreDominio = $env:USERDNSDOMAIN

# Encuentra todas las GPOs en el dominio actual

write-host "Buscando GPOs en el dominio $NombreDominio"

Import-Module grouppolicy

$gposdominio = Get-GPO -All -Domain $NombreDominio

# Look through each GPO's XML for the string

Write-Host "Comienza la búsqueda...."

foreach ($gpo in $gposdominio) {

    $report = Get-GPOReport -Guid $gpo.Id -ReportType Xml

    if ($report -match $texto) {

        write-host "********** Encontrada palabra en: $($gpo.DisplayName) **********"

    } # end if

    else {

        Write-Host "No encontrada en: $($gpo.DisplayName)"

    } # end else

} # end foreach
