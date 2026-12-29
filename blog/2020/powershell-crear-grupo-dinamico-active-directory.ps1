# Powershell: Crear grupo dinámico Active Directory
# Publicado en El Blog de Negu (2020-10-20): https://www.maquinasvirtuales.eu/powershell-crear-grupo-dinamico-active-directory/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

Import-Module ActiveDirectory
$groupname = "GrupoDinamico"
$users = Get-ADUser -Filter * -SearchBase "ou=DINAMICO,ou=USUARIOS-TEST,ou=PRUEBAS,dc=negu,dc=local"
foreach($user in $users)
{
  Add-ADGroupMember -Identity $groupname -Member $user.samaccountname -ErrorAction SilentlyContinue
}
$members = Get-ADGroupMember -Identity $groupname
foreach($member in $members)
{
  if($member.distinguishedname -notlike "*ou=DINAMICO,ou=USUARIOS-TEST,ou=PRUEBAS,dc=negu,dc=local*")
  {
    Remove-ADGroupMember -Identity $groupname -Member $member.samaccountname
  }
}
