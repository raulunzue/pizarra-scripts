# PowerShell: Script para buscar lineas en ficheros XML
# Publicado en El Blog de Negu (2025-03-06): https://www.maquinasvirtuales.eu/powershell-script-para-buscar-lineas-en-ficheros-xml/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

# Ruta donde están los archivos XML
$path = "V:\MAQUINAS\*.xml"

# Lista para almacenar los resultados
$results = @()

# Recorrer cada archivo XML en la carpeta
Get-ChildItem -Path $path -File | ForEach-Object {
    $file = $_.FullName
    Write-Host "Procesando: $file"

    # Leer el contenido del archivo
    $content = Get-Content -Path $file -Raw

    # Buscar todas las coincidencias en el archivo
    $machRefMatches = Select-String -InputObject $content -Pattern "<MACHREFNO>(\d+)</MACHREFNO>" -AllMatches
    $machNameMatches = Select-String -InputObject $content -Pattern "<MACHNAME>([^<]+)</MACHNAME>" -AllMatches

    # Verificar si se encontraron coincidencias
    if ($machRefMatches -and $machNameMatches) {
        for ($i = 0; $i -lt $machRefMatches.Matches.Count; $i++) {
            $machRefValue = $machRefMatches.Matches[$i].Groups[1].Value  # Extraer MACHREFNO
            $machNameValue = $machNameMatches.Matches[$i].Groups[1].Value  # Extraer MACHNAME

            # Guardar en la lista de resultados
            $results += [PSCustomObject]@{
                MACHREFNO = $machRefValue
                MACHNAME  = $machNameValue
            }
        }
    }
}

# Obtener valores únicos (evitar duplicados)
$uniqueResults = $results | Sort-Object MACHREFNO -Unique

# Mostrar los resultados en pantalla
Write-Host "`nValores únicos encontrados: $($uniqueResults.Count)" -ForegroundColor Cyan
$uniqueResults | ForEach-Object { Write-Host "  ➜ MACHREFNO: $($_.MACHREFNO) | MACHNAME: $($_.MACHNAME)" }

# Guardar en un archivo CSV
$csvFile = "V:\MachRefNo_MachName_ValoresUnicos.csv"
$uniqueResults | Export-Csv -Path $csvFile -NoTypeInformation -Encoding UTF8

Write-Host "`n✅ Proceso finalizado. Revisa el CSV en: $csvFile" -ForegroundColor Cyan
