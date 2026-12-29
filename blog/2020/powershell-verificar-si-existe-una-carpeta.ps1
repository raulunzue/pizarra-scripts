# Powershell: Verificar si existe una carpeta
# Publicado en El Blog de Negu (2020-10-07): https://www.maquinasvirtuales.eu/powershell-verificar-si-existe-una-carpeta/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

##################################
# COMPROBAR SI EXISTE RUTA OFFICE
##################################
$existe32= Test-Path "C:\Program Files (x86)\Microsoft Office\Office16\"
$existe64= Test-Path "C:\Program Files\Microsoft Office\Office16\"

if ($existe64 -eq $True)
{
	#PUNTO DE CONTROL
	 Write-Output "La ruta x64 existe"
}
Else 
{
	If ($existe32 -eq $True)
	{
	#PUNTO DE CONTROL
	Write-Output "La ruta x32 existe"
	}
	Else
	{
	#PUNTO DE CONTROL
	Write-Output "Office16 no se encuentra en el sistema"
	}
}
