# Documentar granja Citrix XenApp 6.5 con Powershell: Servidores
# Publicado en El Blog de Negu (2013-01-13): https://www.maquinasvirtuales.eu/documentar-granja-citrix-xenapp-6-5-con-powershell-servidores/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

$Servidores = Get-XAServer | sort-object ServerName
$ServidoresContenido = @()
Foreach ($Servidor in $Servidores)
{
    $Serv = "" | select-Object Nombre, Citrix, SistemaOperativo, Carpeta, Zona, Eleccion, Hotfixes
    #Formateamos la salida
    $Serv.Nombre= $Servidor.ServerName

    $ServidorCitrix = $Servidor.CitrixProductName + ", " + $Servidor.CitrixVersion + ", " + $Servidor.CitrixEdition + ", " + $Servidor.CitrixServicePack
    $Serv.Citrix += "$ServidorCitrix"

    $SO=$Servidor.OSVersion.ToString() + ", " + $Servidor.OSServicePack
    $Serv.SistemaOperativo = $SO

    $Serv.Carpeta = $Servidor.FolderPath

    $Serv.Zona = $Servidor.ZoneName

    $Serv.Eleccion = $Servidor.ElectionPreference

    $Hotfixes = Get-XAServerHotfix -ServerName $Servidor.ServerName | sort-object Valid
    $Serv.Hotfixes = ""
    Foreach($hotfix in $hotfixes)
    {
        if ($hotfix.Valid)
        {
            $Serv.Hotfixes += "\t;" + $hotfix.HotfixName + ";\n"
        }
        else
        {
            $Serv.Hotfixes += "\t" + $hotfix.HotfixName + " (Reemplazado)\n"
        }
    }
    $ServidoresContenido += $Serv

}
