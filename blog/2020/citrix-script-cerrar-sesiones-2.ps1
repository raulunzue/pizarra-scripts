# Citrix: Script cerrar sesiones
# Publicado en El Blog de Negu (2020-05-15): https://www.maquinasvirtuales.eu/citrix-script-cerrar-sesiones/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

# Cargamos modulo
    Add-PSSnapin Citrix.Broker.Admin.V2
#Obtenemos las sesiones
     $sesiones=Get-BrokerSession | Select-Object Username | Set-Content C:\Scripts\Usuario.txt
# Limpiamos los espacios en blanco
    (gc C:\Scripts\Usuario.txt) | ? {$_.trim() -ne "" } | Set-Content C:\Scripts\Usuario.txt
    (gc C:\Scripts\Usuario.txt) -replace ("@{UserName=", "") -replace ("}", "") | Set-Content C:\Scripts\Usuario.txt
    (gc C:\Scripts\Usuario.txt) | ? {$_.trim() -ne "" } | Set-Content C:\Scripts\Usuario.txt
    $Existe=(gc C:\Scripts\Usuario.txt)
#Cerramos todas las sesiones de los usuarios detectadas
    If ($Existe)
    {
        ForEach ($user in $(Get-Content C:\Scripts\Usuario.txt))
        {
            # Generamos log
            $date= Get-Date
            #$log = Write-Output "$date, Forzamos cierre sesion de $user"
            Add-Content "$date, Forzamos cierre sesion de $user" -Path "C:\Scripts\sesiones-cerradas.log"
            Get-BrokerSession -Username $user | Stop-BrokerSession

        }
    }
    Else
    {
     # Generamos log
            $date= Get-Date
            $log = Write-Output "$date, No hay sesiones que cerrar"
            Add-Content $log -Path "C:\Scripts\sesiones-cerradas.log"
    }
Remove-Item C:\Scripts\Usuario.txt
