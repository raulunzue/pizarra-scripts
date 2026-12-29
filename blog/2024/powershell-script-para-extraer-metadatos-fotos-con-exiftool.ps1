# Powershell: Script para extraer metadatos fotos con ExifTool
# Publicado en El Blog de Negu (2024-06-08): https://www.maquinasvirtuales.eu/powershell-script-para-extraer-metadatos-fotos-con-exiftool/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

# RAUL UNZUE - ELBLOGDENEGU
# Script PowerShell para extraer metadatos de una imagen usando ExifTool, convertir GPS a decimal y generar un fichero HTML con enlace a Google Maps

#param (
    #[string]$ImagePath,
    #[string]$OutputHtmlPath = "C:\Users\ELBLOGDENEGU\Downloads\exiftool\output.html"
#)

$ImagePath = "C:\Users\ELBLOGDENEGU\Downloads\exiftool\IMG_5807.JPG"
$OutputHtmlPath = "C:\Users\ELBLOGDENEGU\Downloads\exiftool\output.html"

# Función para convertir coordenadas GPS en formato decimal
function Convert-GPSToDecimal {
    param (
        [string]$coordinate,
        [string]$hemisphere
    )

    # Elimina "°", "'", " y " y cualquier otra marca
    $coordinate = $coordinate -replace ' deg', ''
    $coordinate = $coordinate -replace '°', ' ' -replace "'", ' ' -replace '"', ''

    $parts = $coordinate -split "\s+"
    $degrees = [double]$parts[0]
    $minutes = [double]$parts[1]
    $seconds = [double]$parts[2]

    $decimal = $degrees + ($minutes / 60) + ($seconds / 3600)
    
    if ($hemisphere -match "[SsWw]") {
        $decimal = -$decimal
    }

    return [math]::Round($decimal, 6)
}

# Verifica si la ruta de la imagen fue proporcionada
if (-not $ImagePath) {
    Write-Host "Uso: .\Get-ExifDataAndGenerateHtml.ps1 -ImagePath <ruta_a_la_imagen> [-OutputHtmlPath <ruta_del_html>]"
    exit
}

# Verifica si la imagen existe
if (-not (Test-Path $ImagePath)) {
    Write-Host "La imagen especificada no se encontró: $ImagePath"
    exit
}

# Ejecuta ExifTool para extraer los metadatos de la imagen
$exifData = & C:\Users\ELBLOGDENEGU\Downloads\exiftool\exiftool.exe $ImagePath | Out-String

# Analiza los datos EXIF
$metaData = @{}
$exifData -split "`n" | ForEach-Object {
    $line = $_ -split ": "
    if ($line.Count -eq 2) {
        $metaData[$line[0].Trim()] = $line[1].Trim()
    }
}

# Muestra los datos en una tabla en la consola
$metaData.GetEnumerator() | Format-Table -AutoSize

# Crear el contenido HTML
$htmlContent = @"
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <title>Metadatos de la Imagen</title>
</head>
<body>
    <h1>Metadatos de la Imagen</h1>
"@

# Añadir la tabla con la información destacada
$htmlContent += "<table border='1'>
    <tr><th>Etiqueta</th><th>Valor</th></tr>
    <tr><td>Fecha y Hora de Captura</td><td>$($metaData['Date/Time Original'])</td></tr>
    <tr><td>Resolución</td><td>$($metaData['Image Width']) x $($metaData['Image Height'])</td></tr>
</table>"

# Añadir la tabla con el resto de metadatos
$htmlContent += "<h2>Otros Metadatos</h2>
<table border='1'>
    <tr><th>Etiqueta</th><th>Valor</th></tr>
@"

foreach ($key in $metaData.Keys) {
    if ($key -ne 'Date/Time Original' -and $key -ne 'Image Width' -and $key -ne 'Image Height') {
        $htmlContent += "<tr><td>$key</td><td>$($metaData[$key])</td></tr>`n"
    }
}

$htmlContent += "</table>"

# Verifica si hay datos de GPS y añade el enlace y la imagen de Google Maps
if ($metaData.ContainsKey("GPS Latitude") -and $metaData.ContainsKey("GPS Longitude")) {
    $latitude = $metaData["GPS Latitude"]
    $longitude = $metaData["GPS Longitude"]

    # Extraer el hemisferio de las coordenadas
    $latitudeHemisphere = $latitude[-1]
    $longitudeHemisphere = $longitude[-1]

    # Convertir las coordenadas a formato decimal
    $latitudeDecimal = Convert-GPSToDecimal -coordinate $latitude -hemisphere $latitudeHemisphere
    $longitudeDecimal = Convert-GPSToDecimal -coordinate $longitude -hemisphere $longitudeHemisphere

    # Verifica si la conversión es correcta
    Write-Host "Latitud Decimal: $latitudeDecimal"
    Write-Host "Longitud Decimal: $longitudeDecimal"

    # Actualizar los metadatos de la imagen con las nuevas coordenadas en formato decimal
    $updateResult = & C:\Users\ELBLOGDENEGU\Downloads\exiftool\exiftool.exe "-GPSLatitude=$latitudeDecimal" "-GPSLongitude=$longitudeDecimal" "-GPSLatitudeRef=" "-GPSLongitudeRef=" $ImagePath

    if ($updateResult -like "*1 image files updated*") {
        Write-Host "Los metadatos GPS de la imagen han sido actualizados a formato decimal."
    } else {
        Write-Host "Hubo un problema al actualizar los metadatos GPS de la imagen."
    }

    # Genera el enlace a Google Maps
    $googleMapsUrl = "https://www.google.com/maps/search/?api=1&query=$latitudeDecimal,$longitudeDecimal"
    $htmlContent += "<h2>Enlace a Google Maps</h2>"
    $htmlContent += "<a href='$googleMapsUrl' target='_blank'>Ver en Google Maps</a>"

    # Añadir la captura de imagen de Google Maps
    $mapImageUrl = "https://maps.googleapis.com/maps/api/staticmap?center=$latitudeDecimal,$longitudeDecimal&zoom=15&size=600x300&maptype=roadmap&markers=color:red%7C$latitudeDecimal,$longitudeDecimal&key=YOUR_API_KEY"
    $htmlContent += "<h2>Vista de Google Maps</h2>"
    $htmlContent += "<img src='$mapImageUrl' alt='Google Maps Image'>"

    # Añadir las coordenadas GPS formateadas
    $htmlContent += "<h2>Coordenadas GPS Originales</h2>"
    $htmlContent += "<p>Latitud: $latitude</p>"
    $htmlContent += "<p>Longitud: $longitude</p>"

} else {
    $htmlContent += "<p>No se encontraron datos de GPS en la imagen.</p>"
}

$htmlContent += "
</body>
</html>
@"

# Guardar el contenido HTML en un fichero
$htmlContent | Out-File -FilePath $OutputHtmlPath -Encoding utf8

Write-Host "El archivo HTML ha sido generado y guardado en: $OutputHtmlPath"
