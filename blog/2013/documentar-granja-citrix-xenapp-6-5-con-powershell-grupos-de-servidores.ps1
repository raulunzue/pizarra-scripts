# Documentar granja Citrix XenApp 6.5 con Powershell: Grupos de servidores
# Publicado en El Blog de Negu (2013-01-11): https://www.maquinasvirtuales.eu/documentar-granja-citrix-xenapp-6-5-con-powershell-grupos-de-servidores/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

$Grupos = Get-XAWorkerGroup | sort-object WorkerGroupName 
$GruposDeServidoresContenido = @() 
Foreach ($Grupo in $Grupos) 
{ 
    $Grup = "" | select-Object Nombre, Descripcion, Servidores, Aplicaciones 

    $Grup.Nombre = $Grupo.WorkerGroupName 
    $Grup.Descripcion = $Grupo.Description 

    $Servidores = "" 
    If($Grupo.ServerNames) 
    { 
        $ServidoresOrd = $Grupo.ServerNames | Sort 
        $Grup.Servidores += "Servidores de la granja:\n" 
        foreach($Servidor in $ServidoresOrd) 
        { 
            $Grup.Servidores += "\t" + $Servidor + "\n" 
        } 
    } 
    If($Grupo.ServerGroups) 
    { 
        $ServidoresOrd = $Grupo.ServerGroups | Sort 
        $Grup.Servidores += "Servidores de los grupos:\n" 
        foreach($Servidor in $ServidoresOrd) 
        { 
            $Grup.Servidores += "\t" + $Servidor + "\n" 
        } 
    } 
    If($Grupo.OUs) 
    { 
        $ServidoresOrd = $Grupo.OUs | Sort 
        $Grup.Servidores += "Servidores de las OUs:\n" 
        foreach($Servidor in $ServidoresOrd) 
        { 
            $Grup.Servidores += "\t" + $Servidor + "\n" 
        } 
    } 
    If ((-not $Grupo.ServerNames) -and (-not $Grupo.ServerGroups) -and (-not $Grupo.OUs)) 
    { 
        $Grup.Servidores = "No hay servidores\n" 
    } 

    $Aplicaciones = Get-XAApplication -Computername $Servidor_DC -WorkerGroup $Grupo.WorkerGroupName | Sort-Object BrowserName 
    $Grup.Aplicaciones = "" 
    foreach ($Aplicacion in $Aplicaciones) 
    { 
        $Grup.Aplicaciones += $Aplicacion.BrowserName + "\n" 
    } 

    $GruposDeServidoresContenido += $Grup 
}
