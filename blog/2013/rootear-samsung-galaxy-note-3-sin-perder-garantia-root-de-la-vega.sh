#!/system/bin/sh
# Rootear Samsung Galaxy Note 3 sin perder garantía (Root de la Vega)
# Publicado en El Blog de Negu (2013-11-17): https://www.maquinasvirtuales.eu/rootear-samsung-galaxy-note-3-sin-perder-garantia-root-de-la-vega/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.


#   ___   ___   ___  _____      ___   ____      _      __        _      ____  __     __   
#  | |_) / / \ / / \  | |      | | \ | |_      | |    / /\      \ \  / | |_  / /`_  / /\  
#  |_| \ \_\_/ \_\_/  |_|      |_|_/ |_|__     |_|__ /_/--\      \_\/  |_|__ \_\_/ /_/--\ 
#  By Designgears & Chainfire
#

# Mount system writable
/system/bin/mount -o rw,remount /system

# Copy over files
/system/bin/cp /data/media/0/root_files/su /system/xbin/daemonsu
/system/bin/cp /data/media/0/root_files/su /system/xbin/su
/system/bin/cp /data/media/0/root_files/install-recovery.sh /system/etc/install-recovery.sh
/system/bin/cp /data/media/0/root_files/busybox /system/xbin/busybox
/system/bin/cp /data/media/0/root_files/SuperUser.apk /system/app/SuperUser.apk

# Install Busybox
/system/bin/chown 0.1000 /system/xbin/busybox
/system/bin/chmod 0755 /system/xbin/busybox
/system/xbin/busybox --install -s /system/xbin

# Set perms
/system/bin/chown 0.0 /system/app/SuperUser.apk
/system/bin/chmod 0644 /system/app/SuperUser.apk

/system/bin/chown 0.0 /system/xbin/su
/system/bin/chmod 6755 /system/xbin/su

/system/bin/chown 0.0 /system/etc/install-recovery.sh
/system/bin/chmod 6755 /system/etc/install-recovery.sh

/system/bin/chown 0.0 /system/xbin/daemonsu
/system/bin/chmod 6755 /system/xbin/daemonsu
