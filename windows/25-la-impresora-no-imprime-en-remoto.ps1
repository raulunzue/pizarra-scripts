# La impresora no imprime: cómo arreglarlo en remoto con PowerShell
# Entrada: https://www.maquinasvirtuales.eu/pizarra/windows/25-la-impresora-no-imprime-en-remoto.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return

<#
.SYNOPSIS
  Primer diagnóstico remoto de un PC del dominio cuando "no imprime". La Pizarra de Negu.
.DESCRIPTION
  Sin -Reparar solo lee. Con -Reparar arranca la cola de impresión si está parada (admite -WhatIf y -Confirm).
  Necesita WinRM activado en el equipo remoto y una cuenta administradora en él.
.EXAMPLE
  .\Revisar-Equipo.ps1 -ComputerName PC07
.EXAMPLE
  .\Revisar-Equipo.ps1 -ComputerName PC07,PC08 -Reparar -WhatIf
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    [Parameter(Mandatory)][string[]]$ComputerName,
    [switch]$Reparar,
    # Solo si tu sesión no es ya de un administrador del equipo remoto
    [pscredential]$Credential
)
# Cargar el módulo sin que -WhatIf llene la pantalla de avisos
$w = $WhatIfPreference; $WhatIfPreference = $false
Import-Module CimCmdlets -Verbose:$false
$WhatIfPreference = $w
foreach ($equipo in $ComputerName) {
    try {
        $null = Test-WSMan -ComputerName $equipo -ErrorAction Stop
        $sesion = @{ ComputerName = $equipo; ErrorAction = 'Stop' }
        if ($Credential) { $sesion.Credential = $Credential }
        $s = New-CimSession @sesion
    } catch {
        [pscustomobject]@{ Equipo = $equipo; WinRM = 'Sin respuesta'; Detalle = $_.Exception.Message }
        continue
    }
    try {
        $so    = Get-CimInstance -CimSession $s -ClassName Win32_OperatingSystem
        $cola  = Get-CimInstance -CimSession $s -Query "SELECT * FROM Win32_Service WHERE Name='Spooler'"
        $disco = Get-CimInstance -CimSession $s -Query "SELECT * FROM Win32_LogicalDisk WHERE DeviceID='$($so.SystemDrive)'"
        if ($Reparar -and $cola.State -eq 'Stopped' -and $PSCmdlet.ShouldProcess($equipo, 'Arrancar la cola de impresión')) {
            $r = Invoke-CimMethod -InputObject $cola -MethodName StartService
            if ($r.ReturnValue -ne 0) { Write-Warning "${equipo}: no arrancó (código $($r.ReturnValue))" }
            Start-Sleep -Seconds 3
            $cola = Get-CimInstance -CimSession $s -Query "SELECT * FROM Win32_Service WHERE Name='Spooler'"
        }
        # La lista de impresoras solo se puede pedir con la cola en marcha
        $impr = if ($cola.State -eq 'Running') { (Get-CimInstance -CimSession $s -ClassName Win32_Printer).Name -join '; ' } else { '(cola parada)' }
        [pscustomobject]@{
            Equipo      = $equipo
            WinRM       = 'OK'
            ColaEstado  = $cola.State
            ColaArranque = $cola.StartMode
            LibreGB     = [math]::Round($disco.FreeSpace / 1GB, 1)
            DiasSinReiniciar = [math]::Round(((Get-Date) - $so.LastBootUpTime).TotalDays, 1)
            Impresoras  = $impr
        }
    } finally {
        Remove-CimSession $s -WhatIf:$false
    }
}
