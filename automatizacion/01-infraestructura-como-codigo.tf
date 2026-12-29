# Infraestructura como código: deja de hacer clics
# Entrada: https://www.maquinasvirtuales.eu/pizarra/automatizacion/01-infraestructura-como-codigo.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.

# Ejemplo ilustrativo con el proveedor Telmate de Proxmox
# (los argumentos exactos cambian entre versiones: consulta su documentación)
resource "proxmox_vm_qemu" "servidor_web" {
  name        = "web-01"
  target_node = "pve"
  cores       = 2
  memory      = 2048
}
