# Powershell: Extraer SamAccount desde DisplayName
# Publicado en El Blog de Negu (2021-02-01): https://www.maquinasvirtuales.eu/powershell-extraer-samaccount-desde-displayname/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

##########################################
## RAUL UNZUE - ELBLOGDENEGU
## EXTRAER SAMACCOUNT DE DISPLAYNAME
##########################################

$display = @()
$usuarios = get-content 'C:\Users\elblogdenegu\Desktop\displayname.txt' 
foreach ($n in $usuarios) {
$displaydetails = Get-ADUser -filter { DisplayName -eq $n } | Select name,samAccountName
$display += $displaydetails
}
$display | Export-Csv "C:\Users\elblogdenegu\Desktop\Samaccountname.csv"
