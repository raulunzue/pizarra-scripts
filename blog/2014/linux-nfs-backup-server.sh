#!/bin/sh
# Backup linux a recurso NFS de server WordPress (Apache y Mysql)
# Publicado en El Blog de Negu (2014-09-07): https://www.maquinasvirtuales.eu/linux-nfs-backup-server/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.

cd /mnt/nfs
THEDATE=`date +%d%m%y%H%M`

cp -a /var/www/vhosts/ /mnt/nfs/vhosts 
tar -vczf backup_$THEDATE.tar /mnt/nfs/vhosts
gzip -9 /mnt/nfs/backup_$THEDATE.tar

find /mnt/nfs -name "backup_*" -mtime +5 -type f -print -exec rm {} \;
