# Powershell: Medir tiempo ejecución de un proceso o script
# Publicado en El Blog de Negu (2024-01-14): https://www.maquinasvirtuales.eu/powershell-medir-tiempo-ejecucion-de-un-proceso-o-script/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

$proceso = Get-Process CalculatorApp
$tiempo = (get-date).Subtract($proceso.starttime)
$minutos = $tiempo.Minutes
$usuario = (Get-WmiObject Win32_Process | ?{ $_.ProcessName -match "CalculatorApp" }).GetOwner().User
$cpu = $proceso.cpu
$ram = $proceso.ws / 1MB
$pc = [System.Net.Dns]::GetHostName()
