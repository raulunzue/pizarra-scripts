# Documentar granja Citrix XenApp 6.5 con Powershell: Aplicaciones
# Publicado en El Blog de Negu (2013-01-09): https://www.maquinasvirtuales.eu/documentar-granja-citrix-xenapp-6-5-con-powershell-aplicaciones/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

#Obtebemos las aplicaciones 
$AplicacionesReport = Get-XAApplicationReport *
$AplicacionesContenido = @() 
foreach ($AppReport in $AplicacionesReport) 
{ 
    $Aplicacion = "" | Select-Object Nombre, Tipo, Carpeta, Comando, Directorio, Usuarios, Grupos, Servidores, Audio, Encriptacion, Resolucion, Color, Habilitada 

    $Aplicacion.Nombre = $AppReport.BrowserName 
    $Aplicacion.Carpeta = $AppReport.FolderPath 

    $Aplicacion.Habilitada = $AppReport.Enabled 

    #Revisamos el tipo de aplicacion 
    If ($AppReport.ApplicationType -eq "Content") 
    { 
        $Aplicacion.Tipo = "Contenido" 
        $Aplicacion.Comando = $AppReport.ContentAddress 

        $Aplicacion.Directorio = "No aplica" 
        $Aplicacion.Audio = "No aplica" 
        $Aplicacion.Encriptacion = "No aplica" 
        $Aplicacion.Resolucion = "No aplica" 
        $Aplicacion.Color = "No aplica" 
        $Aplicacion.Grupos = "No aplica" 
        $Aplicacion.Servidores = "No aplica" 
    } 
    If ($AppReport.ApplicationType -eq "ServerInstalled") 
    { 
        $Aplicacion.Tipo = "Instalada en servidor" 
        $Aplicacion.Comando = $AppReport.CommandLineExecutable 
        $Aplicacion.Directorio = $AppReport.WorkingDirectory 

        $Aplicacion.Audio = $AppReport.AudioType 
        $Aplicacion.Encriptacion = $AppReport.EncryptionLevel 
        $Aplicacion.Resolucion = $AppReport.WindowType 
        $Aplicacion.Color = $AppReport.ColorDepth 

        if ($AppReport.WorkerGroupNames) 
        { 
            $Aplicacion.Grupos = "" 
            foreach ($grupo in $AppReport.WorkerGroupNames) 
            { 
                $Aplicacion.Grupos += $grupo + "\n" 
            } 
        } 
        else 
        { 
            $Aplicacion.Grupos = "No hay grupos de servidores\n" 
        } 

        If ($AppReport.ServerNames) 
        { 
            $Aplicacion.Servidores = "" 
            foreach ($Servidor in $AppReport.ServerNames) 
            { 
                $Aplicacion.Servidores += $Servidor 
            } 
        } 
        else 
        { 
            $Aplicacion.Servidores = "No hay servidores\n" 
        } 

    } 
    If ($AppReport.ApplicationType -eq "StreamedToServer") 
    { 
        $Aplicacion.Tipo = "Streaming" 
        $Aplicacion.Directorio = "No aplica" 
        $Aplicacion.Audio = "No aplica" 
        $Aplicacion.Encriptacion = "No aplica" 
        $Aplicacion.Resolucion = "No aplica" 
        $Aplicacion.Color = "No aplica" 
        $Aplicacion.Grupos = "No aplica" 
        $Aplicacion.Servidores = "No aplica" 
        $Aplicacion.Comando = "No aplica" 
    } 

    $Aplicacion.Usuarios = "" 
    foreach ($usuario in $AppReport.accounts) 
    { 
        $Aplicacion.Usuarios += $usuario.AccountDisplayName + "\n" 
    } 

    $AplicacionesContenido += $Aplicacion 
}
