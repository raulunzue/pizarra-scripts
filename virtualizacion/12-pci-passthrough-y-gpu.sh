#!/usr/bin/env bash
# PCI passthrough: dale a tu VM una tarjeta de verdad
# Entrada: https://www.maquinasvirtuales.eu/pizarra/virtualizacion/12-pci-passthrough-y-gpu.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# 1) ¿Está activa la IOMMU?
sudo dmesg | grep -i -e DMAR -e IOMMU

# 2) Ver los grupos IOMMU y qué hay en cada uno
for g in /sys/kernel/iommu_groups/*; do echo "Grupo ${g##*/}:"; for d in "$g"/devices/*; do echo "  $(lspci -nns "${d##*/}")"; done; done

# 3) Reservar una GPU para vfio-pci al arrancar (IDs de ejemplo, salen de lspci -nn)
echo "options vfio-pci ids=10de:1b81,10de:10f0" | sudo tee /etc/modprobe.d/vfio.conf
