# Powershell: Listar consumo de aplicación
# Publicado en El Blog de Negu (2020-10-31): https://www.maquinasvirtuales.eu/powershell-listar-consumo-de-aplicacion/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

$dia=get-date -Format "dd-MM-yyyy"
$hora=Get-Date -Format "HH:mm:ss"
$processname= 'lync'
$r = get-process -Name $processname -IncludeUserName | Select-Object Name,Username,CPU,WorkingSet,PrivateMemorySize
$resultado = $r | Format-Table Name,Username,@{l="CPU)"; e={$_.cpu / 1024}},@{l="Private Memory (MB)"; e={$_.privatememorysize / 1mb}},@{l="Working Set (MB)"; e={$_.WorkingSet / 1mb}} -AutoSize
$resultado >> C:\Users\runzue\Documents\SCRIPTS\lync.txt
$s = Get-WmiObject Win32_PerfRawData_PerfProc_Process -filter "Name <> '_Total' and Name <> 'Idle'" | Sort PercentProcessorTime -descending | Select -first 5 Name,@{Name="PercentProcessorTime";Expression={($_.PercentProcessorTime/100000/100)/60}},IDProcess,PSComputername | Where-Object { $processname -contains $_.Name}
$resultado2 = $s | Format-Table Name, @{n='Mem (MB)';e={'{0:N0}' -f (($_.Group|Measure-Object WorkingSet -Sum).Sum / 1MB)};a='right'} -AutoSize
$resultado2 >> C:\Users\runzue\Documents\SCRIPTS\lync.txt
Get-Content -Path C:\Users\runzue\Documents\SCRIPTS\lync.txt
