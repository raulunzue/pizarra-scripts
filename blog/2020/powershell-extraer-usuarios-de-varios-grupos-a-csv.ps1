# Powershell: Extraer usuarios de varios grupos a CSV
# Publicado en El Blog de Negu (2020-12-12): https://www.maquinasvirtuales.eu/powershell-extraer-usuarios-de-varios-grupos-a-csv/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

###################
### RAUL UNZUE - ELBLOGDENEGU
### SCRIPT POWERSHELL
## EXTRAER USUARIOS GRUPOS AD
###################

$groups = (Get-AdGroup -SearchBase "OU=IMPRESORAS,DC=NEGU,DC=LOCAL" -filter * | Where {$_.name -like "**"} | select name -expandproperty name) 
$Table = @() 
$Record = @{ 
    "Group Name" = "" 
    "Name" = "" 
    "Username" = "" 
} 
Foreach ($Group in $Groups) { 
    $Arrayofmembers = Get-ADGroupMember -identity $Group -recursive | select name,samaccountname 
    foreach ($Member in $Arrayofmembers) { 
        $Record."Group Name" = $Group 
        $Record."Name" = $Member.name 
        $Record."UserName" = $Member.samaccountname 
        $objRecord = New-Object PSObject -property $Record 
        $Table += $objrecord 
        } 
} $Table | export-csv "C:\Users\raul\Desktop\usuarios-grupos.csv" -NoTypeInformation
