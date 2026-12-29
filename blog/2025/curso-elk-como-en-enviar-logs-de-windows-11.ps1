# Curso ELK: Cómo en Enviar Logs de Windows 11
# Publicado en El Blog de Negu (2025-06-15): https://www.maquinasvirtuales.eu/curso-elk-como-en-enviar-logs-de-windows-11/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

Start-Service winlogbeat

Get-Service winlogbeat

Status   Name               DisplayName
------   ----               -----------
Running  winlogbeat         winlogbeat
