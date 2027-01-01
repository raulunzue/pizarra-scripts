# Pregúntale a tu PC con PowerShell: número de serie, versión, discos y licencia
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/22-preguntale-a-tu-pc-con-powershell.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

$informe = [pscustomobject]@{
  Serie       = (Get-CimInstance Win32_BIOS).SerialNumber
  Modelo      = $pc.Model
  Windows     = $so.Caption
  Compilacion = $so.BuildNumber
}
$informe | Export-Csv "$HOME\mi-pc.csv" -UseCulture -Encoding UTF8 -NoClobber -NoTypeInformation
