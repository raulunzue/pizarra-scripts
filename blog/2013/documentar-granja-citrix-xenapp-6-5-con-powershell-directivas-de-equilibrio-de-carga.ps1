# Documentar granja Citrix XenApp 6.5 con Powershell: Directivas de equilibrio de carga
# Publicado en El Blog de Negu (2013-01-10): https://www.maquinasvirtuales.eu/documentar-granja-citrix-xenapp-6-5-con-powershell-directivas-de-equilibrio-de-carga/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

$Directivas = Get-XALoadBalancingPolicy | Sort-Object Priority 

If ($Directivas) 
{ 
    $DirectivasEquilibrioContenido = @() 
    Foreach ($Directiva in $Directivas) 
    { 
        $Direc = "" | select-Object Nombre, Descripcion, Habilitado, Prioridad, FiltroAC, FiltroIP, FiltroNombre, FiltroUsuario, Preferencia 

        $DirectivaConfiguracion = Get-XALoadBalancingPolicyConfiguration -PolicyName $Directiva.PolicyName -Computername $Servidor_DC 
        $DirectivaFiltro = Get-XALoadBalancingPolicyFilter -PolicyName $Directiva.PolicyName -Computername $Servidor_DC 

        $Direc.Nombre = $Directiva.PolicyName 
        $Direc.Descripcion = $Directiva.Description 
        $Direc.Habilitado = $Directiva.Enabled 
        $Direc.Prioridad = $Directiva.Priority 

        #Filtro AC 
        If($DirectivaFiltro.AccessControlEnabled) 
        { 
            If($DirectivaFiltro.AllowConnectionsThroughAccessGateway) 
            { 
                If($DirectivaFiltro.AllowOtherConnections) 
                { 
                    $Direc.FiltroAC = "Aplicar a todas las demás conexiones" 
                } 
                Else 
                { 
                    $Direc.FiltroAC =  "Filtro:\n" 
                    If($DirectivaFiltro.AccessSessionConditions) 
                    { 
                        ForEach($AccessSessionCondition in $DirectivaFiltro.AccessSessionConditions) 
                        { 
                            $FiltroAC += "\t" + $AccessSessionCondition + "\n" 
                        } 
                    }     
                } 
            } 
        } 
        Else 
        { 
            $Direc.FiltroAC = "No hay Filtro AC\n" 
        } 

        #Filtro Direccion IP 
        If($DirectivaFiltro.ClientIPAddressEnabled) 
        { 
            If($DirectivaFiltro.ApplyToAllClientIPAddresses) 
            { 
                $Direc.FiltroIP = "Aplicar a todas las IPs" 
            } 
            Else 
            { 
                If($DirectivaFiltro.AllowedIPAddresses) 
                { 
                    $Direc.FiltroIP = "IPs Permitidas\n" 
                    ForEach($AllowedIPAddress in $DirectivaFiltro.AllowedIPAddresses) 
                    { 
                        $Direc.FiltroIP += "\t" + $AllowedIPAddress + "\n" 
                    } 
                } 
                If($DirectivaFiltro.DeniedIPAddresses) 
                { 
                    $Direc.FiltroIP += "IPs Ignoradas\n" 
                    ForEach($DeniedIPAddress in $DirectivaFiltro.DeniedIPAddresses) 
                    { 
                        $Direc.FiltroIP += "\t" + $DeniedIPAddress + "\n" 
                    } 
                } 
            } 
        } 
        Else 
        { 
            $Direc.FiltroIP = "No hay Filtro de IP\n" 
        } 

        #Filtro de Nombre del cliente 
        If($DirectivaFiltro.ClientNameEnabled) 
        { 
            If($DirectivaFiltro.ApplyToAllClientNames) 
            { 
                $Direc.FiltroNombre = "Aplicar a todos los clientes\n" 
            } 
            Else 
            { 

                If($DirectivaFiltro.AllowedClientNames) 
                { 
                    $Direc.FiltroNombre += "Clientes permitidos:\n" 
                    ForEach($AllowedClientName in $DirectivaFiltro.AllowedClientNames) 
                    { 
                        $Direc.FiltroNombre += "<li>" + $AllowedClientName + "</li>" 
                    } 
                } 
                If($DirectivaFiltro.DeniedClientNames) 
                { 
                    $Direc.FiltroNombre += "Clientes no permitidos:\n" 
                    ForEach($DeniedClientName in $DirectivaFiltro.DeniedClientNames) 
                    { 
                        $Direc.FiltroNombre += "\t" + $DeniedClientName + "\n" 
                    } 
                } 
            } 
        } 
        Else 
        { 
            $Direc.FiltroNombre = "No hay Filtro de Nombre del cliente\n" 
        } 

        #Filtro de Usuarios 
        If($DirectivaFiltro.AccountEnabled) 
        { 
            If($DirectivaFiltro.ApplyToAnonymousAccounts) 
            { 
                $Direc.FiltroUsuario = "Usuarios Anonimos permitidos\n" 
            } 

            If($DirectivaFiltro.ApplyToAllExplicitAccounts) 
            { 
                $Direc.FiltroUsuario = "Aplicar a los siguientes usuarios:" + $DirectivaFiltro.ApplyToAllExplicitAccounts + "\n" 
            } 
            Else 
            { 
                If($DirectivaFiltro.AllowedAccounts) 
                { 
                    $Direc.FiltroUsuario  += "Usuarios Permitidos:\n" 
                    ForEach($AllowedAccount in $DirectivaFiltro.AllowedAccounts) 
                    { 
                        $Direc.FiltroUsuario  += "\t" +  $AllowedAccount + "\n" 
                    } 
                } 
                If($DirectivaFiltro.DeniedAccounts) 
                { 
                    $Direc.FiltroUsuario  += "Usuarios denegados:\n"                 
                    ForEach($DeniedAccount in $DirectivaFiltro.DeniedAccounts) 
                    { 
                        $Direc.FiltroUsuario  += "\t" + $DeniedAccount + "\n" 
                    } 
                } 
            } 
        } 
        Else 
        { 
            $Direc.FiltroUsuario = "\tNo hay Filtro de Usuarios\n" 
        } 

        #Configuracion de Prioridades de servidores 

        If($DirectivaConfiguracion.WorkerGroupPreferenceAndFailoverState) 
        { 
            If($DirectivaConfiguracion.WorkerGroupPreferences) 
            { 
                ForEach($WorkerGroupPreference in $DirectivaConfiguracion.WorkerGroupPreferences) 
                { 
                        $Direc.Preferencia += "$WorkerGroupPreference\n" 
                } 
            } 
        } 

        #Añadimos la directiva al array 
        $DirectivasEquilibrioContenido += $Direc 

    } 

}
