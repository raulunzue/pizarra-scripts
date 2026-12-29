# Cerrar sesión de usuarios Citrix con Tarea Programada y Powershell
# Publicado en El Blog de Negu (2019-03-02): https://www.maquinasvirtuales.eu/cerrar-sesion-de-usuarios-citrix-con-tarea-programada-y-powershell/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

##############################################################
#SCRIPT CIERRE SESIONES USUARIOS EN CITRIX (TAREA PROGRAMADA)#
#############  Raúl Unzué - ELBLOGDENEGU #####################
##############################################################
##################################
# SOBRE EL CONTROLADOR DE DOMINIO
##################################
# Abrir una sesión persistente y la guardamos en una variable $ConAD
	$ConAD= New-PSSession -ComputerName neguad01.negu.local
# Extraemos los usuarios del grupo a un fichero
	$UsuariosAD=Invoke-Command -Session $ConAD {Get-ADGroupMember “CITRIXKILL” -recursive | Select-Object -Property name | Format-Wide -Column 1 | Out-String}
# Creamos un fichero de texto con el contenido de la variable
	Out-File -InputObject $UsuariosAD -FilePath C:\Users\runzue\Desktop\UsuariosAD.txt 
# Limpiamos los espacios en blanco
	(gc C:\Users\runzue\Desktop\UsuariosAD.txt) | ? {$_.trim() -ne "" } | set-content C:\Users\runzue\Desktop\UsuariosAD.txt
# Agregamos el dominio en cada línea de usuario para poder comparar los datos exportados, esto por mi dominio 
        $Dominio="NEGU\"
        $PathAD= 'C:\Users\runzue\Desktop\UsuariosAD.txt'
        (get-content $PathAD) | foreach { $Dominio + $_ } | set-content $PathAD    

#################################
# SOBRE EL DELLIVERY CONTROLLER
#################################
# Abrir una sesión persistente y la guardamos en una variable $ConDC
	$ConDC= New-PSSession -ComputerName ctxroles01.negu.local
# Lanzamos sobre la sesión persistente la carga de los Snapin de Citrix
	Invoke-Command -Session $ConDC {Add-PSSnapin -Name Citrix*}
# Extraemos los usuarios del Delivery Controller y los guardamos en una variable
	$UsuariosDC=Invoke-Command -Session $ConDC {Get-BrokerSession | Select-Object -Property UserName | Format-Wide -Column 1 | Out-String} 
# Creamos un fichero de texto con el contenido de la variable y limpiamos los espacios
	Out-File -InputObject $UsuariosDC -FilePath C:\Users\runzue\Desktop\UsuariosDC.txt
# Limpiamos los espacios en blanco
	(gc C:\Users\runzue\Desktop\UsuariosDC.txt) | ? {$_.trim() -ne "" } | Set-Content C:\Users\runzue\Desktop\UsuariosDC.txt

################################
# COMPARAMOS LOS FICHEROS
################################
# Comparamos los dos ficheros TXT, para extraer los que están en el grupo de AD
    $AD = Get-Content C:\Users\runzue\Desktop\UsuariosAD.txt | ForEach-Object { $_.Trim() }
    $DC = Get-Content C:\Users\runzue\Desktop\UsuariosDC.txt | ForEach-Object { $_.Trim() }
    # Si queremos los que están en el grupo de directorio activo
    $comp=Compare-Object $AD $DC -IncludeEqual -ExcludeDifferent | Select-Object -Property InputObject | Format-Wide -Column 1 | Out-String
    # Si queremos los que NO están en el grupo de directorio activo
    # $comp=Compare-Object $AD $DC | Select-Object -Property InputObject | Format-Wide -Column 1 | Out-String
    Out-File -InputObject $comp -FilePath C:\Users\runzue\Desktop\UsuariosDiff.txt
    # Limpiamos los espacios en blanco
	(gc C:\Users\runzue\Desktop\UsuariosDiff.txt) | ? {$_.trim() -ne "" } | Set-Content C:\Users\runzue\Desktop\UsuariosDiff.txt

########################################################################
# # CERRAMOS LA SESION DE LOS QUE ESTEN EN EL GRUPO DE ACTIVE DIRECTORY # #
########################################################################
#Cerramos todas las sesiones de los usuarios del grupo de AD

    ForEach ($user in $(Get-Content C:\Users\runzue\Desktop\UsuariosDiff.txt))
    {

        Invoke-Command -Session $ConDC {param($user);Get-BrokerSession -Username $user | Stop-BrokerSession} -ArgumentList $user
        # Generamos log
        $date= Get-Date
        $log = Write-Output "$date, Forzamos cierre sesion $user"
        Add-Content $log -Path "C:\Users\runzue\Desktop\matar-sesiones.log"
    }

#################################
# LIBERAMOS SESIONES EN SERVIDORES
#################################
# Obtenemos las sesiones remotas generados y las cerramos
    Get-PSSession | Remove-PSSession
