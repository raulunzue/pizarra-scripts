# Documentar granja Citrix XenApp 6.5 con Powershell: Información de la granja
# Publicado en El Blog de Negu (2013-01-07): https://www.maquinasvirtuales.eu/documentar-granja-citrix-xenapp-6-5-con-powershell-informacion-de-la-granja/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

$RegConfiguracion = Get-XAConfigurationLog 
$RegConfiguracionContenido = @()
If ($RegConfiguracion.LoggingEnabled)
{
    $Registro = "" | Select-Object Habilitado, Desconectado, Limpiar, Tipo, Autenticacion, Usuario, Servidor, BBDD
    #Registro de Configuración habilitado
    $Registro.Habilitado = $RegConfiguracion.LoggingEnabled
    $Registro.Desconectado = $RegConfiguracion.ChangesWhileDisconnectedAllowed
    $Registro.Limpiar = $RegConfiguracion.CredentialsOnClearLogRequired

    $Registro.Tipo = $RegConfiguracion.DatabaseType
    $Registro.Autenticacion = $RegConfiguracion.AuthenticationMode
    $Registro.Usuario = $RegConfiguracion.UserName
    $Conexion=$RegConfiguracion.ConnectionString.Split(";")
    $Servidor=$Conexion[0].Split("=")
    $Registro.Servidor=$Servidor[1]
    $BBDD=$Conexion[1].Split("=")
    $Registro.BBDD=$BBDD[1]

    $RegConfiguracionContenido += $Registro
}
Else
{
    #Registro de configuracion deshabilitado
}
