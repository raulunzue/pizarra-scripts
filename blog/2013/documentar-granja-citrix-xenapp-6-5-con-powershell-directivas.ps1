# Documentar granja Citrix XenApp 6.5 con Powershell: Directivas
# Publicado en El Blog de Negu (2013-01-20): https://www.maquinasvirtuales.eu/documentar-granja-citrix-xenapp-6-5-con-powershell-directivas/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

$PSCitrixGPO=New-PSDrive -Name CitrixGPO -PSProvider CitrixGroupPolicy -Root \ -FarmGPO $Servidor_DC -Scope Global
$Directivas = Get-CtxGroupPolicy -DriveName CitrixGPO
ForEach ($Policy in $Directivas)
{    
    $Directiva.Nombre = $Policy.PolicyName
    $Directiva.Descripcion = $Policy.Description
    $Directiva.Tipo = $Policy.Type
    $Directiva.Habilitada = $Policy.Enabled
    $Directiva.Prioridad = $Policy.Priority

    $Filtros = Get-CtxGroupPolicyFilter -PolicyName $Policy.PolicyName -DriveName CitrixGPO
    $Configuracion = Get-CtxGroupPolicyConfiguration -PolicyName $Policy.PolicyName -DriveName CitrixGPO

    #Procesamos los filtros
    if ($Filtros)
    {
        Foreach ($Filtro in $Filtros)
        {
            $Directiva.Filtro += "\tNombre: " + $Filtro.FilterName + "\n"
            $Directiva.Filtro += "\tTipo: " + $Filtro.Type + "\n"
            $Directiva.Filtro += "\tHabilitado: " + $Filtro.Enabled + "\n"
            $Directiva.Filtro += "\tModo: " + $Filtro.Mode + "\n"
            $Directiva.Filtro += "\tValor: " + $Filtro.FilterValue + "\n\n"
        }
    }
    Else
    {
        $Directiva.Filtro = "No hay Filtros\n"
    }

    #Procesamos la configuracion
    If ($Configuracion.Type -eq "Computer")
    {
        If (($Configuracion.Farmname.State -ne "NotConfigured") -or ($Configuracion.WorkLoadName.State -ne "NotConfigured"))
        {
            $Directiva.Configuracion += "Administración de energía y capacidad\n"
            If ($Configuracion.Farmname.State -ne "NotConfigured")
            {
                $Directiva.Configuracion += "\tNombre de la comunidad: " + $Configuracion.Farmname.Value + "\n"
            }
            If ($Configuracion.WorkLoadName.State -ne "NotConfigured")
            {
                $Directiva.Configuracion += "\tNombre de la carga de trabajo: " + $Configuracion.WorkLoadName.Value + "\n"
            }
        }
...

}
