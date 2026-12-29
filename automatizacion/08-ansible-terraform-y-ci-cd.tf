# Ansible + Terraform y CI/CD: la cadena completa
# Entrada: https://www.maquinasvirtuales.eu/pizarra/automatizacion/08-ansible-terraform-y-ci-cd.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.

# Ejemplo muy simplificado de recurso en Terraform
resource "proxmox_virtual_environment_vm" "servidor_web" {
  node_name = "pve-01"
  name      = "web-server-01"
  # ... resto de la configuración
}
