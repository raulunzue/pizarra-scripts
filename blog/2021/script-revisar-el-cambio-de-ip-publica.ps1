# Script: Revisar el cambio de IP Pública
# Publicado en El Blog de Negu (2021-05-02): https://www.maquinasvirtuales.eu/script-revisar-el-cambio-de-ip-publica/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

# EL BLOG DE NEGU
# COMPROBAR IP PUBLICA
# RAUL UNZUE - 01052021
## FECHA Y HORA
    $date = Get-Date -Format "dd-MM-yyyy"
    $hora = Get-Date -Format "HH:mm:ss"
## LOG
    $Logfile = "c:\temp\ip-publica.log"
    Start-Transcript -Path $Logfile -Append
## REVISAMOS SI EXISTE EL FICHERO TXT
    $ipold = Get-Content "c:\temp\ip-publica-old.txt" 
    ## VALIDAMOS SI EXISTE
    if ($ipold -eq $null){
        # SI NO EXISTE. Comprobar IP Pública y llevar a fichero
        Echo "No existe"
        Invoke-RestMethod -Uri http://checkip.amazonaws.com -Method Get | Out-File "c:\temp\ip-publica-old.txt"
    }
    else {
        # COMO EXISTE VALIDAMOS LA ACTUAL CON LA ANTIGUA
        Echo "El fichero ip-publica-old.txt existe"
        # Limpiamos los espacios en blanco y exportamos a TXT
        (Get-Content "c:\temp\ip-publica-old.txt") | ? {$_.trim() -ne "" } | Set-Content "c:\temp\ip-publica-old.txt"
        $ipold = Get-Content "c:\temp\ip-publica-old.txt"
        # AVERIGUAMOS LA IP ACTUAL
        Invoke-RestMethod -Uri http://checkip.amazonaws.com -Method Get | Out-File "c:\temp\ip-publica-actual.txt"
        (Get-Content "c:\temp\ip-publica-actual.txt") | ? {$_.trim() -ne "" } | Set-Content "c:\temp\ip-publica-actual.txt"
        $ipactual = Get-Content "c:\temp\ip-publica-actual.txt"
        if ($ipold -eq $ipactual) {
            Echo "Las IPs son iguales y no hay cambios $date - $hora"
        }
        else {
            Echo "No son iguales"
            # ACTUALIZAMOS EL FICHERO PARA LA PROXIMA VEZ
            Invoke-RestMethod -Uri http://checkip.amazonaws.com -Method Get | Out-File "c:\temp\ip-publica-old.txt"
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
            $emailMessage.Subject = "IP PUBLICA MODIFICADA" 
            $emailMessage.IsBodyHtml = $true #true or false depends
            $emailMessage.Body = "<h2>¡IP Pública ha sido modificada!</h2>"
            $emailMessage.Body += "Su conexión disponía de la IP <FONT SIZE=6><strong>$ipold</strong></font> y ha sido modificada por <FONT SIZE=6><strong>$ipactual</strong></font>"
            $emailMessage.Body += "<p>Volveremos a comprobarlo nuevamente cada hora</p>"
            $SMTPClient = New-Object System.Net.Mail.SmtpClient( $emailSmtpServer , $emailSmtpServerPort )
            $SMTPClient.EnableSsl = $False
            $SMTPClient.Credentials = New-Object System.Net.NetworkCredential( $emailSmtpUser , $emailSmtpPass );
            $SMTPClient.Send( $emailMessage ) 

        }
    }

# PARAR LOG
    Stop-Transcript
