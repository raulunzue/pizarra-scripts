# Powershell: Modificar formato fecha
# Publicado en El Blog de Negu (2013-05-12): https://www.maquinasvirtuales.eu/powershell-modificar-formato-fecha/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

$fechas = Get-Content c:\temp\fechas\fechas.txt

foreach ($fecha in $fechas) {

                $posicion1 = $fecha.IndexOf("-")

                $dia = $fecha.Substring(0,$posicion1)

                $resto = $fecha.Substring($posicion1+1)

                $posicion2 = $resto.IndexOf("-")

                $mes = $resto.Substring(0,$posicion2)

                $ano = $resto.Substring($posicion2+1)

                $fecha_nueva = "$mes $dia, 20$ano"

                Write-Output $fecha_nueva

}
