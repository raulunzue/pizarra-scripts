# Ampliar Volumen Microsoft S2D por Powershell
# Publicado en El Blog de Negu (2019-02-20): https://www.maquinasvirtuales.eu/ampliar-volumen-microsoft-s2d-por-powershell/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

[SRVS2D01]: PS C:\Users\Administrador\Documents> Get-VirtualDisk Volume2 | Get-Disk | Get-Partition | Where PartitionNumber -Eq 2

DiskPath: \\?\Disk{7e751d7b-232b-46cb-9b2f-5be0794c446c}

PartitionNumber DriveLetter Offset Size Type
--------------- ----------- ------ ---- ----
2 135266304 499.87 GB Basic
