# Hardening Adobe Reader DC
# Publicado en El Blog de Negu (2019-03-08): https://www.maquinasvirtuales.eu/hardening-adobe-reader-dc/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

#Parar la tarea  actualizacion automatica

Stop-ScheduledTask -TaskName  'Adobe Acrobat Update Task'

Disable-ScheduledTask -TaskName 'Adobe Acrobat Update Task'

#No actualizar Adobe Reader DC al iniciar el programa

Set-ItemProperty 'HKLM:\SOFTWARE\WOW6432Node\Adobe\Adobe ARM\Legacy\Reader\{AC76BA86-7AD7-1034-7B44-AC0F074E4100}' -Name 'Mode' -Value 0 -Force
