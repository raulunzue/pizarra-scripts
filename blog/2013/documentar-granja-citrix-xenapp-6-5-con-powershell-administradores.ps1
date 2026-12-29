# Documentar granja Citrix XenApp 6.5 con Powershell: Administradores
# Publicado en El Blog de Negu (2013-01-08): https://www.maquinasvirtuales.eu/documentar-granja-citrix-xenapp-6-5-con-powershell-administradores/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

#Obtenemos los administradores
$Administradores = Get-XAAdministrator | sort-object AdministratorName 
$AdministradoresContenido = @() 
#Tratamos cada administrador
Foreach ($Administrador in $Administradores) 
{ 
    $Admin = "" | select-Object Administrador, Tipo, Habilitado, PermGranja, PermCarpetas 

    $Admin.Administrador = $Administrador.AdministratorName 
    $Admin.Tipo = $Administrador.AdministratorType 
    $Admin.Habilitado = $Administrador.Enabled 
    #Si es de tipo Custom obtenemos los permisos individuales
    If ($Admin.Tipo -eq "Custom") 
    { 
        $Admin.PermGranja = "" 
        Foreach ($PermisoGranja in $Administrador.FarmPrivileges) 
        { 
            $Admin.PermGranja += "$PermisoGranja\n" 
        } 

        $Admin.PermCarpetas = "" 
        $AdministradorPermisos = $Administrador.FolderPrivileges | Sort-Object FolderPath 
        Foreach ($PermisoCarpeta in $AdministradorPermisos) 
        { 
            $Permiso = $PermisoCarpeta.ToString() 
            $Carpeta = $Permiso.substring(0,$Permiso.IndexOf(":") + 1) 
            $Admin.PermCarpetas += "$Carpeta\n" 

            $Permisos = $Permiso.substring($Permiso.IndexOf(":") +1) 
            $PermisosSalida = $Permisos.replace(",","\n\t") 
            $Admin.PermCarpetas += "\t$PermisosSalida\n" 

        } 
    } 
    #Si es de tipo admin o solo ver, no tiene permisos individuales
    Else 
    {     
        $Admin.PermGranja = "" 
        $Admin.PermCarpetas = ""     
    } 

    $AdministradoresContenido += $Admin 
}
