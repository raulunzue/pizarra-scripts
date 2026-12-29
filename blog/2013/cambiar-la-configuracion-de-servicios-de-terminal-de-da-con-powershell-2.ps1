# Cambiar la configuración de Servicios de Terminal de DA con Powershell
# Publicado en El Blog de Negu (2013-05-26): https://www.maquinasvirtuales.eu/cambiar-la-configuracion-de-servicios-de-terminal-de-da-con-powershell/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

$UsuarioDN = $Usuario.DistinguishedName
$UsuarioOU = [ADSI] "LDAP://$UsuarioDN"
$UsuarioOU.PSBase.invokeSet("TerminalServicesProfilePath",$TSPerfil)
$UsuarioOU.PSBase.invokeSet("TerminalServicesHomeDrive",$TSHomeLetra)
$UsuarioOU.PSBase.invokeSet("TerminalServicesHomeDirectory",$TSHomeCarpeta)
$UsuarioOU.setinfo()
