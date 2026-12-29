# Seguridad de Active Directory: proteger las llaves del reino
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/17-seguridad-de-active-directory.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

# Quién tiene privilegios de dominio, incluidos los grupos anidados
Get-ADGroupMember -Identity "Domain Admins" -Recursive | Select-Object Name, SamAccountName

# Cuentas habilitadas con contraseña que nunca caduca
Get-ADUser -Filter "Enabled -eq 'True' -and PasswordNeverExpires -eq 'True'" | Select-Object Name

# Cuentas de usuario sin uso en 90 días
Search-ADAccount -AccountInactive -TimeSpan 90.00:00:00 -UsersOnly | Where-Object Enabled
