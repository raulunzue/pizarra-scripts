# Powershell: Script para arrancar máquina vía Wake On Lan
# Publicado en El Blog de Negu (2023-12-10): https://www.maquinasvirtuales.eu/powershell-script-para-arrancar-maquina-via-wake-on-lan/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.
# ATENCIÓN: cambia cosas. Quita la línea «return» solo cuando lo hayas leído y adaptado.
return

PS /Users/elblogdenegu> Get-Content ./script-wol.ps1
# EL BLOG DE NEGU
# MAC DEL EQUIPO CON WoL ACTIVADO
$MacPCWoL = "60:BE:B4:0A:83:92"
# CONVERTIMOS MAC A MATRIZ BYTES
$MacByteArray = $MacPCWoL -split "[:-]" | ForEach-Object { [Byte] "0x$_"}
[Byte[]] 
# LANZAMOS EL PAQUETE MAGICO
$MagicPacket = (,0xFF * 6) + ($MacByteArray  * 16)
$UdpClient = New-Object System.Net.Sockets.UdpClient
$UdpClient.Connect(([System.Net.IPAddress]::Broadcast),7)
$UdpClient.Send($MagicPacket,$MagicPacket.Length)
$UdpClient.Close()
