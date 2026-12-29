# Powershell: Script para comprobar precio Criptomonedas API Binance
# Publicado en El Blog de Negu (2021-10-11): https://www.maquinasvirtuales.eu/powershell-script-para-comprobar-precio-criptomonedas-api-binance/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

###############################
## RAUL UNZUE - ELBLOGDENEGU
## PRECIO CRIPTOMONEDA
##############################
$Moneda = "ADA"
## LOG
$Logfile = "/Users/elblogdenegu/Documents/criptomonedas.log"
Start-Transcript -Path $Logfile -Append

# FECHA Y HORA
    $date = Get-Date -Format "dd-MM-yyyy"
    $hora = Get-Date -Format "HH:mm:ss"

# PRECIO EN EUROS DE ADA
$ADA=Invoke-RestMethod -Uri "https://api.binance.com/api/v3/ticker/price?symbol=ADAEUR" -Method get | Select-Object -ExpandProperty price

# COMPROBAR VALOR
if ($ADA -ge 1)
{
   echo "ADA a las $hora del día $date, vale $ADA €, que es mayor que 1 euro"
    # ENVIO CORREO DE INFO
        $emailSmtpServer = "smtp.servidor.com"
        $emailSmtpServerPort = "587"
        $emailSmtpUser = "email@dominio.com"
        $emailSmtpPass = "Introducir-Contraseña"

        $emailFrom = "email@dominio.com"
        $emailTo = "emaildestino@dominio.com"
        $emailcc="emaildestino2@dominio.com"

        $emailMessage = New-Object System.Net.Mail.MailMessage( $emailFrom , $emailTo )
        $emailMessage.cc.add($emailcc)
        $emailMessage.Subject = "PRECIO DE ADA" 
        $emailMessage.IsBodyHtml = $true #true or false depends
        $emailMessage.Body = "<h2>¡ADA tiene un valor mayor a 100€!</h2>"
        $emailMessage.Body += "El precio actual de ADA es de <FONT SIZE=6><strong>$ADA euros</strong></font>"
        $emailMessage.Body += "<p>Volveremos a comprobarlo nuevamente cada hora</p>"
        $SMTPClient = New-Object System.Net.Mail.SmtpClient( $emailSmtpServer , $emailSmtpServerPort )
        $SMTPClient.EnableSsl = $False
        $SMTPClient.Credentials = New-Object System.Net.NetworkCredential( $emailSmtpUser , $emailSmtpPass );
        $SMTPClient.Send( $emailMessage ) 
}
else {
  echo "ADA a las $hora del día $date, vale $ADA €, que es menor que 1 euro"
}

# EXPORTAMOS A EXCEL
    $Output = New-Object -TypeName PSObject -Property @{
            Moneda = $Moneda
            Precio = $ADA
            Hora = $hora
            Fecha = $date
          } | Select-Object Moneda,Precio,Hora,Fecha
    $Output | Export-Csv -NoTypeInformation -Path "/Users/elblogdenegu/Documents/criptomonedas-ADA.csv" -Append

# POPUP EN SESION WINDOWS

#if ($ADA -le 2) {
    #wlrmdr -s 25 -f 2 -t PRECIO ADA -m Atencion! El precio de ADA está muy bajo. ¡Deberías comprar!
#}

Stop-Transcript
