# Powershell: Extraer grupo de SAMACCOUNT en una tabla
# Publicado en El Blog de Negu (2021-02-01): https://www.maquinasvirtuales.eu/powershell-extraer-grupo-de-samaccount-en-una-tabla/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

##########################################
## RAUL UNZUE - ELBLOGDENEGU
## EXTRAER GRUPO DESDE SAMACCOUNT
##########################################

$samaccount = @()
$Users= get-content "C:\Users\elblogdenegu\Desktop\Samaccountname.txt"
foreach ($User in $Users) {
    Get-AdUser -Identity $User |
    Get-ADPrincipalGroupMembership | 
    Select @{n='Username';e={$User}},@{n='GroupName';e={$_.Name}}, groupCategory >> "C:\Users\elblogdenegu\Desktop\grupos.txt"
}
