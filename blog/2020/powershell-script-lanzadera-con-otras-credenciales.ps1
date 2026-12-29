# Powershell: script lanzadera con otras credenciales
# Publicado en El Blog de Negu (2020-10-08): https://www.maquinasvirtuales.eu/powershell-script-lanzadera-con-otras-credenciales/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

# PASAMOS CREDENCIALES EN BASE64 - USUARIO
$Usuario = 'ZQBsAGIAbABvAGcAZABlAG4AZQBnAHUA';
$otroUsuario = [System.Text.Encoding]::Unicode.GetString([System.Convert]::FromBase64String($Usuario))
# PASAMOS CREDENCIALES EN BASE64 - CONTRASEÑA
$Pw = 'ZQBsAGIAbABvAGcAZABlAG4AZQBnAHUA'
$otroUsuarioClave = [System.Text.Encoding]::Unicode.GetString([System.Convert]::FromBase64String($Pw))
# NOMBRE DE SERVER
$hostname = c:\windows\system32\hostname.exe
# CONEXION CON CREDENCIALES ELEVADAS
$otroUsuarioClaveSS = $otroUsuarioClave | ConvertTo-SecureString -Force -AsPlainText
$myCredencial = New-Object System.Management.Automation.PsCredential("$env:userdomain\$otroUsuario", $otroUsuarioClaveSS)
$otroUsuarioSesion = New-PSSession -ComputerName $hostname -Credential $myCredencial
# PUNTO DE CONTROL
Write-Host "Ejecutando bajo el contexto de: $env:userdomain\$env:username"
# EJECUCION SCRIPT
Invoke-Command -Session $otroUsuarioSesion -FilePath "C:\script-prueba.ps1"
# PUNTO DE CONTROL
Write-Host "Ejecutando bajo el contexto de: $env:userdomain\$env:username"
# CIERRE SESION
Get-PSSession | Remove-PSSession
