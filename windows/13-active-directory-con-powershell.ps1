# Gestionar Active Directory con PowerShell
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/13-active-directory-con-powershell.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

# Usuarios de una OU con su correo y departamento
Get-ADUser -Filter * -SearchBase "OU=Ventas,DC=empresa,DC=local" -Properties mail, Department |
    Select-Object Name, SamAccountName, mail, Department

# Cuentas de usuario sin actividad en los últimos 90 días
Search-ADAccount -AccountInactive -TimeSpan 90.00:00:00 -UsersOnly |
    Select-Object Name, LastLogonDate, Enabled

# Exportar el resultado a CSV para abrirlo en Excel
Get-ADUser -Filter "Enabled -eq 'False'" | Export-Csv C:\Informes\deshabilitados.csv -NoTypeInformation -Encoding UTF8
