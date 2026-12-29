# Configuración desatendida de servidor VMware ESXi con powershell (IV)
# Publicado en El Blog de Negu (2013-01-25): https://www.maquinasvirtuales.eu/configuracion-desatendida-de-servidor-vmware-esxi-con-powershell-iv/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

#Configuracion ScratchConfig
Write-Host -foregroundcolor green "- Configuracion de Scratch"
$CarpetaScratch = "vmstore:"+$NombreDatacenter+"<wbr></wbr>\"+$DatastoreScratch+"\.<wbr></wbr>scratch-"+$NombreServidor
mkdir $CarpetaScratch

$opcion = "ScratchConfig.<wbr></wbr>ConfiguredScratchLocation"
$valor = "/vmfs/volumes/"+$<wbr></wbr>DatastoreScratch+"/.scratch-"+<wbr></wbr>$NombreServidor

$ServidorSratch = get-AdvancedSetting -Entity $NombreServidor -Name $opcion | set-advancedSetting -Value $valor -confirm:$false
#Fin Configuracion ScratchConfig<img title="Más..." alt="" src="https://www.maquinasvirtuales.eu/ochyhegr/js/tinymce/plugins/wordpress/img/trans.gif" />
