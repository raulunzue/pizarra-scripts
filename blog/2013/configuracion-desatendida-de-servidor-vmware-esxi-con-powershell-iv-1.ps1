# Configuración desatendida de servidor VMware ESXi con powershell (IV)
# Publicado en El Blog de Negu (2013-01-25): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-iv/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Configuracion Syslog
Write-Host -foregroundcolor green "- Configuracion del servidor Syslog"
$ServidorHostSyslog = Set-VMHostSysLogServer -VMHost $ServidorHost -SysLogServer $ServidorSyslog

#Abrimos el cortafuegos
$syslogFirewallExceptions = Get-VMHostFirewallException -VMHost $ServidorHost | where {$_.Name.StartsWith('syslog')}
$syslogFirewallExceptions | Set-VMHostFirewallException -Enabled $true

#Cambiamos el nivel de los logs
$opcion = "Config.HostAgent.log.level"
$valor = "error"
$errorlevel = get-AdvancedSetting -Entity $NombreServidor -Name $opcion | set-advancedSetting -Value $valor -confirm:$false

$opcion2 = "Vpx.Vpxa.config.log.level"
$valor2 = "error"
$errorlevel = get-AdvancedSetting -Entity $NombreServidor -Name $opcion2 | set-advancedSetting -Value $valor2 -confirm:$false

#Fin Configuracion Syslog
