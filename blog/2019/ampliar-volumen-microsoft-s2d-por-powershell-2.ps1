# Ampliar Volumen Microsoft S2D por Powershell
# Publicado en El Blog de Negu (2019-02-20): https://www.maquinasvirtuales.eu/ampliar-volumen-microsoft-s2d-por-powershell/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

[SRVS2D01]: PS C:\Users\Administrador\Documents> Get-Volume

DriveLetter FileSystemLabel FileSystem DriveType HealthStatus OperationalStatus SizeRemaining Size
----------- --------------- ---------- --------- ------------ ----------------- ------------- ----
Recovery NTFS Fixed Healthy OK 1.92 GB 2.24 GB
D SDCARD NTFS Removable Healthy OK 21.8 GB 59.62 GB
C Windows NTFS Fixed Healthy OK 117.3 GB 220.69 GB
Volume2 CSVFS Fixed Unhealthy OK 1.32 GB 499.81 GB
