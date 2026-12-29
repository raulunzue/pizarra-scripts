# Documentar granja Citrix XenApp 6.5 con Powershell: Información de la granja
# Publicado en El Blog de Negu (2013-01-07): https://www.maquinasvirtuales.eu/documentar-granja-citrix-xenapp-6-5-con-powershell-informacion-de-la-granja/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

#Servidor Citrix al que conectarnos
$Servidor_DC = "XENAPP01"
#Obtenemos los servidores
$Servidores = Get-XAServer | sort-object ServerName
#Obtenemos las aplicaciones
$AplicacionesReport = Get-XAApplicationReport -Computername $Servidor_DC *
#Obtenemos la información de la granja
$Granja = Get-XAFarm -Computername $Servidor_DC 

#Creamos el objeto para formatear la salida
$GranjaContenido = @()
$GranjaInformacion = "" | Select-Object Nombre, Version, NumeroServidores, NumeroAplicaciones
$GranjaInformacion.Nombre = $Granja.FarmName
$GranjaInformacion.Version = $Granja.ServerVersion
$GranjaInformacion.NumeroServidores = $Servidores.Count
$GranjaInformacion.NumeroAplicaciones = $AplicacionesReport.Count
