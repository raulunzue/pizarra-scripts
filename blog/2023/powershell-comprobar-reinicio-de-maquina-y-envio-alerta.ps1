# Powershell: Comprobar reinicio de máquina y envío alerta
# Publicado en El Blog de Negu (2023-12-16): https://www.maquinasvirtuales.eu/powershell-comprobar-reinicio-de-maquina-y-envio-alerta/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

################################################
# SCRIPT EL BLOG DE NEGU - 14/12/2023
# Revisar reinicio máquina y alerta por correo
################################################
######
# NOMBRE MAQUINA
$hostname = hostname
# SABER DIA ACTUAL
$dia = Get-Date
# EXTRAEMOS FECHA DEL ULTIMO REINICIO
$reinicio = Get-WmiObject win32_operatingsystem |
select csname, @{LABEL='LastBootUpTime';EXPRESSION={$_.ConverttoDateTime($_.lastbootuptime)}}
# VEMOS LA DIFERENCIA DE DIAS, FILTRANDO LOS RESULTADOS
$Diferencia = $dia.Date - $reinicio.LastBootUpTime.Date
$Diferencia.TotalDays
If ($Diferencia.TotalDays -eq "0") {
# ENVIO CORREO CON LA INFORMACION
$fechareinicio = $reinicio.LastBootUpTime.Date
$EncodedTextMAIL = “ZQBsAGIAbABvAGcAZABlAG4AZQBnAHUA”
$DecodedTextMAIL = [System.Text.Encoding]::Unicode.GetString([System.Convert]::FromBase64String($EncodedTextMAIL))
$EncodedTextPW = “ZQBsAGIAbABvAGcAZABlAG4AZQBnAHUA”
$DecodedTextPW = [System.Text.Encoding]::Unicode.GetString([System.Convert]::FromBase64String($EncodedTextPW))

$emailSmtpServer = "smtp.servidor.com"
$emailSmtpServerPort = "587"
$emailSmtpUser = "$DecodedTextMAIL"
$emailSmtpPass = "$DecodedTextPW"

$emailFrom = "email@dominio.com"
$emailTo = "emaildestino@dominio.com"
$emailcc="emaildestino2@dominio.com"

$emailMessage = New-Object System.Net.Mail.MailMessage( $emailFrom , $emailTo )
$emailMessage.cc.add($emailcc)
$emailMessage.Subject = "MAQUINA $hostname NO SE HA REINICIADO"
$emailMessage.IsBodyHtml = $true #true or false depends
$emailMessage.Body = "¡REINICIO MAQUINA $hostname!"
$emailMessage.Body += "No hay reinicio de $hostname"
$emailMessage.Body += "Volveremos a comprobarlo nuevamente mañana"
$SMTPClient = New-Object System.Net.Mail.SmtpClient( $emailSmtpServer , $emailSmtpServerPort )
$SMTPClient.EnableSsl = $False
$SMTPClient.Credentials = New-Object System.Net.NetworkCredential( $emailSmtpUser , $emailSmtpPass );
$SMTPClient.Send( $emailMessage )
}
Else{
# ENVIO CORREO CON LA INFORMACION
$fechareinicio = $reinicio.LastBootUpTime.Date
$EncodedTextMAIL = “ZQBsAGIAbABvAGcAZABlAG4AZQBnAHUA”
$DecodedTextMAIL = [System.Text.Encoding]::Unicode.GetString([System.Convert]::FromBase64String($EncodedTextMAIL))
$EncodedTextPW = “ZQBsAGIAbABvAGcAZABlAG4AZQBnAHUA”
$DecodedTextPW = [System.Text.Encoding]::Unicode.GetString([System.Convert]::FromBase64String($EncodedTextPW))

$emailSmtpServer = "smtp.servidor.com"
$emailSmtpServerPort = "587"
$emailSmtpUser = "$DecodedTextMAIL"
$emailSmtpPass = "$DecodedTextPW"
$emailFrom = "email@dominio.com"
$emailTo = "emaildestino@dominio.com"
$emailcc="emaildestino2@dominio.com"

$emailMessage = New-Object System.Net.Mail.MailMessage( $emailFrom , $emailTo )
$emailMessage.cc.add($emailcc)
$emailMessage.Subject = "REINICIO MAQUINA $hostname REPORTADO"
$emailMessage.IsBodyHtml = $true #true or false depends
$emailMessage.Body = "¡REINICIO MAQUINA $hostname!"
$emailMessage.Body += "El ultimo reinicio de $hostname fue el <span style="font-size: xx-large;"><strong>$fechareinicio</strong></span>"
$emailMessage.Body += "Volveremos a comprobarlo nuevamente mañana"
$SMTPClient = New-Object System.Net.Mail.SmtpClient( $emailSmtpServer , $emailSmtpServerPort )
$SMTPClient.EnableSsl = $False
$SMTPClient.Credentials = New-Object System.Net.NetworkCredential( $emailSmtpUser , $emailSmtpPass );
$SMTPClient.Send( $emailMessage )
}
