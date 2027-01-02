# Scripts de La Pizarra de Negu

Scripts de las entradas y vídeos de [La Pizarra de Negu](https://elblogdenegu.com/pizarra), de [El Blog de Negu](https://www.maquinasvirtuales.eu).

| Script | Para qué sirve |
|---|---|
| [`soporte-windows/Revisar-Equipo.ps1`](soporte-windows/Revisar-Equipo.ps1) | Primer diagnóstico remoto de un PC cuando «no imprime»: cola de impresión, impresoras, disco y días sin reiniciar. |

Los scripts del blog están en [elblogdenegu](https://github.com/raulunzue/elblogdenegu).

## Revisar-Equipo.ps1

```powershell
.\Revisar-Equipo.ps1 -ComputerName PC07                     # solo lee
.\Revisar-Equipo.ps1 -ComputerName PC07 -Reparar -WhatIf    # qué haría
.\Revisar-Equipo.ps1 -ComputerName PC07 -Reparar            # arranca la cola si está parada
```

Necesita Windows PowerShell 5.1, WinRM activado en el equipo remoto (mejor por GPO y con el puerto 5985 abierto solo a la red de administración) y una cuenta administradora en él. Si tu sesión no lo es, añade `-Credential (Get-Credential)`.

Probado entre un controlador de dominio y un Windows 11 24H2 de laboratorio.

**Antes de usarlo:** léelo, pruébalo en un equipo de pruebas y úsalo solo en equipos que administres.

## Código de las entradas

### Almacenamiento

- [Copias de seguridad: la regla 3-2-1 y más allá](https://www.maquinasvirtuales.eu/pizarra/almacenamiento/08-copias-de-seguridad-3-2-1.html): [`08-copias-de-seguridad-3-2-1.sh`](almacenamiento/08-copias-de-seguridad-3-2-1.sh)

### Automatizacion

- [Infraestructura como código: deja de hacer clics](https://www.maquinasvirtuales.eu/pizarra/automatizacion/01-infraestructura-como-codigo.html): [`01-infraestructura-como-codigo.tf`](automatizacion/01-infraestructura-como-codigo.tf)
- [Terraform: conceptos y comandos básicos](https://www.maquinasvirtuales.eu/pizarra/automatizacion/02-terraform-conceptos-y-comandos.html): [`02-terraform-conceptos-y-comandos-1.sh`](automatizacion/02-terraform-conceptos-y-comandos-1.sh) · [`02-terraform-conceptos-y-comandos-2.tf`](automatizacion/02-terraform-conceptos-y-comandos-2.tf)
- [Terraform en tu infraestructura: Proxmox, Hyper-V y Docker](https://www.maquinasvirtuales.eu/pizarra/automatizacion/03-terraform-en-tu-infraestructura.html): [`03-terraform-en-tu-infraestructura.tf`](automatizacion/03-terraform-en-tu-infraestructura.tf)
- [Ansible: inventarios y playbooks](https://www.maquinasvirtuales.eu/pizarra/automatizacion/04-ansible-inventarios-y-playbooks.html): [`04-ansible-inventarios-y-playbooks-1.yml`](automatizacion/04-ansible-inventarios-y-playbooks-1.yml) · [`04-ansible-inventarios-y-playbooks-2.yml`](automatizacion/04-ansible-inventarios-y-playbooks-2.yml)
- [Ansible: variables, facts, condicionales y bucles](https://www.maquinasvirtuales.eu/pizarra/automatizacion/05-ansible-variables-facts-y-bucles.html): [`05-ansible-variables-facts-y-bucles.yml`](automatizacion/05-ansible-variables-facts-y-bucles.yml)
- [Ansible: roles, handlers y Ansible Galaxy](https://www.maquinasvirtuales.eu/pizarra/automatizacion/06-ansible-roles-handlers-y-galaxy.html): [`06-ansible-roles-handlers-y-galaxy-1.yml`](automatizacion/06-ansible-roles-handlers-y-galaxy-1.yml) · [`06-ansible-roles-handlers-y-galaxy-2.yml`](automatizacion/06-ansible-roles-handlers-y-galaxy-2.yml)
- [Ansible + Terraform y CI/CD: la cadena completa](https://www.maquinasvirtuales.eu/pizarra/automatizacion/08-ansible-terraform-y-ci-cd.html): [`08-ansible-terraform-y-ci-cd.tf`](automatizacion/08-ansible-terraform-y-ci-cd.tf)

### Bases de datos

- [Bases de datos: relacional o no relacional](https://www.maquinasvirtuales.eu/pizarra/bases-de-datos/01-relacional-vs-no-relacional.html): [`01-relacional-vs-no-relacional.js`](bases-de-datos/01-relacional-vs-no-relacional.js)

### Ciberseguridad

- [Wazuh: SIEM y XDR libre para vigilar tus equipos](https://www.maquinasvirtuales.eu/pizarra/ciberseguridad/24-wazuh.html): [`24-wazuh.sh`](ciberseguridad/24-wazuh.sh)
- [Playbooks, decoders y workflows: que el SOC no improvise](https://www.maquinasvirtuales.eu/pizarra/ciberseguridad/30-playbooks-y-workflows-del-soc.html): [`30-playbooks-y-workflows-del-soc.xml`](ciberseguridad/30-playbooks-y-workflows-del-soc.xml)
- [Monitorizar el propio SOC: Prometheus, Alertmanager, Grafana y Loki](https://www.maquinasvirtuales.eu/pizarra/ciberseguridad/32-monitorizar-el-soc.html): [`32-monitorizar-el-soc.yml`](ciberseguridad/32-monitorizar-el-soc.yml)
- [¿Quién tiene abierto un soporte remoto en tu red? Cázalo con PowerShell](https://www.maquinasvirtuales.eu/pizarra/ciberseguridad/39-soporte-remoto-colado.html): [`39-soporte-remoto-colado.ps1`](ciberseguridad/39-soporte-remoto-colado.ps1)
- [Sin malware: cómo ver con Sysmon lo que hacen con las herramientas de Windows](https://www.maquinasvirtuales.eu/pizarra/ciberseguridad/42-herramientas-del-sistema.html): [`42-herramientas-del-sistema-1.xml`](ciberseguridad/42-herramientas-del-sistema-1.xml) · [`42-herramientas-del-sistema-2.xml`](ciberseguridad/42-herramientas-del-sistema-2.xml)
- [La máquina virtual que no has instalado tú](https://www.maquinasvirtuales.eu/pizarra/ciberseguridad/43-maquinas-virtuales-ocultas.html): [`43-maquinas-virtuales-ocultas.ps1`](ciberseguridad/43-maquinas-virtuales-ocultas.ps1)

### Dispositivos

- [Raspberry Pi: de la caja a tu primer proyecto](https://www.maquinasvirtuales.eu/pizarra/dispositivos/01-raspberry-pi.html): [`01-raspberry-pi-1.sh`](dispositivos/01-raspberry-pi-1.sh) · [`01-raspberry-pi-2.py`](dispositivos/01-raspberry-pi-2.py)
- [ESP32: tu primer proyecto con WiFi](https://www.maquinasvirtuales.eu/pizarra/dispositivos/02-esp32.html): [`02-esp32.py`](dispositivos/02-esp32.py)

### Linux

- [Redes en Linux: ip, ss y compañía](https://www.maquinasvirtuales.eu/pizarra/linux/07-redes-en-linux.html): [`07-redes-en-linux.sh`](linux/07-redes-en-linux.sh)
- [Acabas de instalar Ubuntu: lo primero que hay que hacer](https://www.maquinasvirtuales.eu/pizarra/linux/12-despues-de-instalar-ubuntu.html): [`12-despues-de-instalar-ubuntu.sh`](linux/12-despues-de-instalar-ubuntu.sh)

### Redes

- [DNS: la agenda de contactos de internet](https://www.maquinasvirtuales.eu/pizarra/redes/04-dns.html): [`04-dns.sh`](redes/04-dns.sh)
- [TCP, UDP y puertos: cartas certificadas y postales](https://www.maquinasvirtuales.eu/pizarra/redes/05-tcp-udp-y-puertos.html): [`05-tcp-udp-y-puertos.sh`](redes/05-tcp-udp-y-puertos.sh)
- [Switch, router y direcciones MAC: quién reparte qué](https://www.maquinasvirtuales.eu/pizarra/redes/06-switches-routers-y-mac.html): [`06-switches-routers-y-mac.sh`](redes/06-switches-routers-y-mac.sh)
- [VPN: un túnel privado por una red que no es tuya](https://www.maquinasvirtuales.eu/pizarra/redes/10-vpn.html): [`10-vpn.sh`](redes/10-vpn.sh)
- [MikroTik sin router: instala RouterOS en Proxmox o VirtualBox](https://www.maquinasvirtuales.eu/pizarra/redes/16-mikrotik-en-proxmox.html): [`16-mikrotik-en-proxmox-1.sh`](redes/16-mikrotik-en-proxmox-1.sh) · [`16-mikrotik-en-proxmox-2.sh`](redes/16-mikrotik-en-proxmox-2.sh)
- [Asegurar un MikroTik: los primeros 10 minutos](https://www.maquinasvirtuales.eu/pizarra/redes/17-mikrotik-asegurar-router.html): [`17-mikrotik-asegurar-router.sh`](redes/17-mikrotik-asegurar-router.sh)
- [¿Han entrado en tu MikroTik? Qué revisar](https://www.maquinasvirtuales.eu/pizarra/redes/18-mikrotik-comprobar-intrusion.html): [`18-mikrotik-comprobar-intrusion.sh`](redes/18-mikrotik-comprobar-intrusion.sh)
- [MikroTik: dar internet a un equipo detrás del router (NAT)](https://www.maquinasvirtuales.eu/pizarra/redes/19-mikrotik-nat.html): [`19-mikrotik-nat-1.sh`](redes/19-mikrotik-nat-1.sh) · [`19-mikrotik-nat-2.sh`](redes/19-mikrotik-nat-2.sh)

### Virtualizacion

- [Snapshots: tu botón de deshacer (y por qué no son copias de seguridad)](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/05-snapshots-no-son-backups.html): [`05-snapshots-no-son-backups.sh`](virtualizacion/05-snapshots-no-son-backups.sh)
- [Redes virtuales: switches, VLANs y NAT dentro del hipervisor](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/06-redes-virtuales.html): [`06-redes-virtuales.sh`](virtualizacion/06-redes-virtuales.sh)
- [Contenedores frente a máquinas virtuales: primos, no gemelos](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/07-contenedores-vs-maquinas-virtuales.html): [`07-contenedores-vs-maquinas-virtuales.sh`](virtualizacion/07-contenedores-vs-maquinas-virtuales.sh)
- [Plantillas y clonado: 50 VMs en lo que tardas en hacer un café](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/09-plantillas-y-clonado.html): [`09-plantillas-y-clonado.sh`](virtualizacion/09-plantillas-y-clonado.sh)
- [virtio: por qué tus VMs vuelan con los drivers adecuados](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/11-virtio-y-paravirtualizacion.html): [`11-virtio-y-paravirtualizacion.sh`](virtualizacion/11-virtio-y-paravirtualizacion.sh)
- [PCI passthrough: dale a tu VM una tarjeta de verdad](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/12-pci-passthrough-y-gpu.html): [`12-pci-passthrough-y-gpu.sh`](virtualizacion/12-pci-passthrough-y-gpu.sh)
- [¿Qué plataforma de virtualización elijo?](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/21-que-plataforma-elegir.html): [`21-que-plataforma-elegir.sh`](virtualizacion/21-que-plataforma-elegir.sh)
- [Qué es un contenedor: tu aplicación con todo lo que necesita, en una caja](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/22-que-es-un-contenedor.html): [`22-que-es-un-contenedor.sh`](virtualizacion/22-que-es-un-contenedor.sh)
- [Docker Compose: una aplicación de varios contenedores en un fichero](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/24-docker-compose.html): [`24-docker-compose.yml`](virtualizacion/24-docker-compose.yml)
- [Seguridad de contenedores: que tu caja no sea un coladero](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/28-seguridad-de-contenedores.html): [`28-seguridad-de-contenedores.yml`](virtualizacion/28-seguridad-de-contenedores.yml)
- [Pods, Deployments y YAML: describir lo que quieres](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/32-pods-deployments-y-yaml.html): [`32-pods-deployments-y-yaml.yml`](virtualizacion/32-pods-deployments-y-yaml.yml)
- [Servicios e Ingress: cómo se llega a tus aplicaciones](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/33-servicios-e-ingress.html): [`33-servicios-e-ingress.yml`](virtualizacion/33-servicios-e-ingress.yml)
- [ConfigMaps, Secrets y RBAC: configuración y permisos](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/34-configmaps-secrets-y-rbac.html): [`34-configmaps-secrets-y-rbac.yml`](virtualizacion/34-configmaps-secrets-y-rbac.yml)
- [Redes en Kubernetes y políticas de red](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/35-redes-y-politicas-de-red.html): [`35-redes-y-politicas-de-red.yml`](virtualizacion/35-redes-y-politicas-de-red.yml)
- [Almacenamiento en Kubernetes: volúmenes persistentes y CSI](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/36-almacenamiento-en-kubernetes.html): [`36-almacenamiento-en-kubernetes.yml`](virtualizacion/36-almacenamiento-en-kubernetes.yml)
- [Hardening de Kubernetes: límites, seguridad y buenas prácticas](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/38-hardening-de-kubernetes.html): [`38-hardening-de-kubernetes.yml`](virtualizacion/38-hardening-de-kubernetes.yml)
- [Mapeo de recursos en Proxmox: ponle nombre a tu gráfica y a tus carpetas](https://www.maquinasvirtuales.eu/pizarra/virtualizacion/48-mapeo-de-recursos-y-directorios-en-proxmox.html): [`48-mapeo-de-recursos-y-directorios-en-proxmox.sh`](virtualizacion/48-mapeo-de-recursos-y-directorios-en-proxmox.sh)

### Windows

- [DNS y Active Directory: sin DNS no hay dominio](https://www.maquinasvirtuales.eu/pizarra/windows/11-dns-y-active-directory.html): [`11-dns-y-active-directory.ps1`](windows/11-dns-y-active-directory.ps1)
- [Usuarios, grupos y unidades organizativas: ordenar el directorio](https://www.maquinasvirtuales.eu/pizarra/windows/12-usuarios-grupos-y-unidades-organizativas.html): [`12-usuarios-grupos-y-unidades-organizativas.ps1`](windows/12-usuarios-grupos-y-unidades-organizativas.ps1)
- [Gestionar Active Directory con PowerShell](https://www.maquinasvirtuales.eu/pizarra/windows/13-active-directory-con-powershell.html): [`13-active-directory-con-powershell.ps1`](windows/13-active-directory-con-powershell.ps1)
- [Controladores de dominio, replicación, sitios y roles FSMO](https://www.maquinasvirtuales.eu/pizarra/windows/15-controladores-replicacion-y-fsmo.html): [`15-controladores-replicacion-y-fsmo.ps1`](windows/15-controladores-replicacion-y-fsmo.ps1)
- [Kerberos, NTLM y la hora: por qué el reloj manda en un dominio](https://www.maquinasvirtuales.eu/pizarra/windows/16-kerberos-ntlm-y-la-hora.html): [`16-kerberos-ntlm-y-la-hora.ps1`](windows/16-kerberos-ntlm-y-la-hora.ps1)
- [Seguridad de Active Directory: proteger las llaves del reino](https://www.maquinasvirtuales.eu/pizarra/windows/17-seguridad-de-active-directory.html): [`17-seguridad-de-active-directory.ps1`](windows/17-seguridad-de-active-directory.ps1)
- [Integrar Linux y otros sistemas con Active Directory](https://www.maquinasvirtuales.eu/pizarra/windows/19-integrar-linux-y-otros-sistemas-con-ad.html): [`19-integrar-linux-y-otros-sistemas-con-ad.sh`](windows/19-integrar-linux-y-otros-sistemas-con-ad.sh)
- [PowerShell para soporte técnico: diez comandos y tres scripts para el inventario de un PC](https://www.maquinasvirtuales.eu/pizarra/windows/21-powershell-para-soporte-tecnico.html): [`21-powershell-para-soporte-tecnico.ps1`](windows/21-powershell-para-soporte-tecnico.ps1)
- [Pregúntale a tu PC con PowerShell: número de serie, versión, discos y licencia](https://www.maquinasvirtuales.eu/pizarra/windows/22-preguntale-a-tu-pc-con-powershell.html): [`22-preguntale-a-tu-pc-con-powershell.ps1`](windows/22-preguntale-a-tu-pc-con-powershell.ps1)
- [WinRM desde cero: administra otro PC con PowerShell y ciérralo después](https://www.maquinasvirtuales.eu/pizarra/windows/24-winrm-desde-cero.html): [`24-winrm-desde-cero-1.ps1`](windows/24-winrm-desde-cero-1.ps1) · [`24-winrm-desde-cero-2.ps1`](windows/24-winrm-desde-cero-2.ps1) · [`24-winrm-desde-cero-3.ps1`](windows/24-winrm-desde-cero-3.ps1)
- [La impresora no imprime: cómo arreglarlo en remoto con PowerShell](https://www.maquinasvirtuales.eu/pizarra/windows/25-la-impresora-no-imprime-en-remoto.html): [`25-la-impresora-no-imprime-en-remoto.ps1`](windows/25-la-impresora-no-imprime-en-remoto.ps1)
- [Windows 11 desatendido en Proxmox: instalar sin tocar el teclado](https://www.maquinasvirtuales.eu/pizarra/windows/26-windows-11-desatendido-en-proxmox.html): [`26-windows-11-desatendido-en-proxmox.xml`](windows/26-windows-11-desatendido-en-proxmox.xml)

## Licencia

MIT: úsalo y cámbialo libremente, sin garantías.
