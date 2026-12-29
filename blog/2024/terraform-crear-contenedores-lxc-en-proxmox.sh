#!/bin/bash
# Terraform: Crear contenedores LXC en Proxmox
# Publicado en El Blog de Negu (2024-02-24): https://www.maquinasvirtuales.eu/terraform-crear-contenedores-lxc-en-proxmox/
# Tal y como salió en la entrada: puede haber quedado antiguo. Léelo y pruébalo antes en un equipo de pruebas.


# ACTUALIZAR SISTEMA
apt update
apt upgrade -y 

# INSTALAR NGINX
apt install nginx -y

# HABILITAR SERVICIO NGINX
systemctl start nginx
systemctl enable nginx
