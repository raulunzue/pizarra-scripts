# Scripts de La Pizarra de Negu

Scripts de las entradas y vídeos de [La Pizarra de Negu](https://elblogdenegu.com/pizarra), de [El Blog de Negu](https://www.maquinasvirtuales.eu).

| Script | Para qué sirve |
|---|---|
| [`soporte-windows/Revisar-Equipo.ps1`](soporte-windows/Revisar-Equipo.ps1) | Primer diagnóstico remoto de un PC cuando «no imprime»: cola de impresión, impresoras, disco y días sin reiniciar. |

## Revisar-Equipo.ps1

```powershell
.\Revisar-Equipo.ps1 -ComputerName PC07                     # solo lee
.\Revisar-Equipo.ps1 -ComputerName PC07 -Reparar -WhatIf    # qué haría
.\Revisar-Equipo.ps1 -ComputerName PC07 -Reparar            # arranca la cola si está parada
```

Necesita Windows PowerShell 5.1, WinRM activado en el equipo remoto (mejor por GPO y con el puerto 5985 abierto solo a la red de administración) y una cuenta administradora en él. Si tu sesión no lo es, añade `-Credential (Get-Credential)`.

Probado entre un controlador de dominio y un Windows 11 24H2 de laboratorio.

**Antes de usarlo:** léelo, pruébalo en un equipo de pruebas y úsalo solo en equipos que administres.

## Licencia

MIT: úsalo y cámbialo libremente, sin garantías.
