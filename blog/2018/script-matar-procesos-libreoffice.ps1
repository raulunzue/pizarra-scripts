# Script Matar Procesos Libreoffice
# Publicado en El Blog de Negu (2018-06-24): https://www.maquinasvirtuales.eu/script-matar-procesos-libreoffice/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

##############################################################################
##############
############# Script Raúl para el Blog de Negu - 24062018
############# 
############ Parar procesos con más de 60 segundos en memoria
##############################################################################
# Clear-Host
# Cargamos una variable con la hora menos 60 segundos
$60Segundos = (Get-Date).AddSeconds(-60)
# Cargamos variable con el cmd más antiguo en memoria
$Procs = get-process -name soffice.bin -ErrorAction SilentlyContinue | Sort StartTime | Select -First 1
# Empezamos a escribir el log
# Start-Transcript ("c:\script\log\matar-procesos{0:yyyyMMdd-HHmmss}.log" -f (Get-Date))
# Si existen procesos en memoria los comprueba
if ($Procs -ne $null)
{
# Revisamos los IDs
ForEach ($ProcID in $Procs.ID)
{
# Vemos la diferencia de tiempo
$diferencia = $60Segundos - $Procs.StartTime
# Si la diferencia es igual o mayor que 1 minuto
if ($diferencia.Minutes -ge '1')
{
$hora1 = Get-Date
# Matamos los IDs de los procesos de más o igual a 1 minuto 
stop-process -id $ProcID -Force
# Exportamos todo a un fichero log
$log1 = Write-Output "Forzamos cierre proceso $ProcID, el dia $hora1, llevaba $diferencia minutos"
Add-Content $log1 -Path "c:\script\log\matar-procesos.log"
Write-Output "##############PROCESOS CERRADOS###############"
Write-Output "Forzamos cierre proceso $ProcID, el dia $hora1, llevaba $diferencia minutos"
Write-Output "##########FIN PROCESOS CERRADOS###############"
} 
# Si hay procesos soffice pero no tienen más de o igual de 1 minuto 
else 
{
$hora2 = Get-Date
# Exportamos todo a un fichero log
$log2 = Write-Output "$hora2, no hay procesos de mas de 60seg que cerrar"
Add-Content $log2 -Path "c:\script\log\matar-procesos.log"
Write-Output "##############NO HAY PROCESOS DE 60SEG###############"
Write-Output "$hora2, no hay procesos de mas de 60seg que cerrar"
Write-Output "##########FIN PROCESOS CERRADOS###############"
}
}
}
# Si no existen procesos soffice en memoria
else
{
$hora3 = Get-Date
# Exportamos todo a un fichero log
$log3 = Write-Output "$hora3, no hay procesos que cerrar"
Add-Content $log3 -Path "c:\script\log\matar-procesos.log"
Write-Output "##############NO HAY PROCESOS A CERRAR########"
Write-Output "$hora3, no hay procesos que cerrar"
Write-Output "##########FIN PROCESOS CERRADOS###############"
#Liberamos variables para nueva ejecucion
Remove-Variable 60segundos
Remove-Variable Procs
}
# Parar la escritura del log
# Stop-Transcript
