# Powershell: Saber ruta SYSVOL de GPO
# Publicado en El Blog de Negu (2021-02-01): https://www.maquinasvirtuales.eu/powershell-saber-ruta-sysvol-de-gpo/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

$GPO = Get-GPO -Name NOMBRE-DE-GPO
$GPOID = $GPO.Id
$GPODom = $GPO.DomainName
$GPODisp = $GPO.DisplayName
$PrefPath = "\\$($GPODom)\SYSVOL\$($GPODom)\Policies\{$($GPOID)}"
