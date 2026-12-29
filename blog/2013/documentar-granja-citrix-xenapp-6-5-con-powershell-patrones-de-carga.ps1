# Documentar granja Citrix XenApp 6.5 con Powershell: Patrones de Carga
# Publicado en El Blog de Negu (2013-01-12): https://www.maquinasvirtuales.eu/documentar-granja-citrix-xenapp-6-5-con-powershell-patrones-de-carga/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

$Patrones = Get-XALoadEvaluator | sort-object LoadEvaluatorName 
$PatronesContenido = @() 
Foreach ($Patron in $Patrones) 
{ 
    $Patro = "" | select-Object Nombre, Descripcion, Tipo, Reglas 

    $Patro.Nombre = $Patron.LoadEvaluatorName 
    $Patro.Descripcion = $Patron.Description 

    If($Patron.IsBuiltIn) 
    { 
        $Patro.Tipo = "Sistema" 
    } 
    else 
    { 
        $Patro.Tipo = "Usuario" 
    } 

    If($Patron.ApplicationUserLoadEnabled) 
    { 
        $usuarios = $Patron.ApplicationUserLoad 
        $app = $Patron.ApplicationBrowserName 
        $Patro.Reglas += "Carga de Usuarioes en la aplicacion:  $usuarios usuarios en la aplicación $app\n" 
    } 
    else 
    { 

    } 
    If($Patron.ContextSwitchesEnabled) 
    { 
        $min = $Patron.ContextSwitches[0] 
        $max = $Patron.ContextSwitches[1] 
        $Patro.Reglas += "Cambios de contexto: entre $min y $max\n" 
    } 
    else 
    { 

    } 
    If($Patron.CpuUtilizationEnabled) 
    { 
        $min = $Patron.CPUUtilization[0] 
        $max = $Patron.CPUUtilization[1] 
        $Patro.Reglas += "Utilización de CPU: entre $min y $max \n" 
    } 
    else 
    { 

    } 
    If($Patron.DiskDataIOEnabled) 
    { 
        $min = $Patron.DiskDataIO[0] 
        $max = $Patron.DiskDataIO[1] 
        $Patro.Reglas += "E/S de datos en disco: entre $min y $max \n" 
    } 
    else 
    { 

    } 
    If($Patron.DiskOpeartionsEnabled) 
    { 
        $min = $Patron.DiskOperations[0] 
        $max = $Patron.DiskOperations[1] 
        $Patro.Reglas += "Operaciones en disco: entre $min y $max \n" 
    } 
    else 
    { 

    } 
    If($Patron.IPRangesEnabled) 
    { 
        $Patro.Reglas += "Intervalo IP\n" 
    } 
    else 
    { 

    } 
    If($Patron.LoadThrottlingEnabled) 
    { 
        $valor = $Patron.LoadThrottling 
        $Patro.Reglas += "Regulación de carga: $valor\n" 
    } 
    else 
    { 

    } 
    If($Patron.MemoryUsageEnabled) 
    { 
        $min = $Patron.MemoryUsage[0] 
        $max = $Patron.MemoryUsage[1] 
        $Patro.Reglas += "Utilización de memoria: entre $min y $max \n" 
    } 
    else 
    { 

    } 
    If($Patron.PageFaultsEnabled) 
    { 
        $min = $Patron.PageFaults[0] 
        $max = $Patron.PageFaults[1] 
        $Patro.Reglas += "Errores de página: entre $min y $max \n" 
    } 
    else 
    { 

    } 
    If($Patron.PageSwapsEnabled) 
    { 
        $min = $Patron.PageSwaps[0] 
        $max = $Patron.PageSwaps[1] 
        $Patro.Reglas += "Intercambios de paginación: entre $min y $max \n" 
    } 
    else 
    { 

    } 
    If($Patron.ScheduleEnabled) 
    { 
        $Lunes = $Patron.MondaySchedule 
        $Martes = $Patron.TuesdaySchedule 
        $Miercoles = $Patron.WednesdaySchedule 
        $Jueves = $Patron.ThursdaySchedule 
        $Viernes = $Patron.FridaySchedule 
        $Sabado = $Patron.SaturdaySchedule 
        $Domingo = $Patron.SundaySchedule 

        $Patro.Reglas += "Programación\n" 
        $Patro.Reglas += "\tLunes: $Lunes\n" 
        $Patro.Reglas += "\tMartes: $Martes\n" 
        $Patro.Reglas += "\tMiercoles: $Miercoles \n" 
        $Patro.Reglas += "\tJueves: $Jueves\n" 
        $Patro.Reglas += "\tViernes: $Viernes\n" 
        $Patro.Reglas += "\tSabado: $Sabado\n" 
        $Patro.Reglas += "\tDomingo: $Domingo\n" 
    } 
    else 
    { 

    } 
    If($Patron.ServerUserLoadEnabled) 
    { 
        $valor =  $Patron.ServerUserLoad 
        $Patro.Reglas += "Carga de usuarios en el servidor: $valor\n" 
    } 
    else 
    { 

    } 

    $PatronesContenido += $Patro 
}
