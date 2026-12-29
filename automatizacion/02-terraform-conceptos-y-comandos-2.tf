# Terraform: conceptos y comandos básicos
# Entrada: https://www.maquinasvirtuales.eu/pizarra/automatizacion/02-terraform-conceptos-y-comandos.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.

terraform {
  required_providers {
    local = { source = "hashicorp/local" }
  }
}

variable "mensaje" {
  default = "Hola desde Terraform"
}

resource "local_file" "saludo" {
  filename = "${path.module}/saludo.txt"
  content  = var.mensaje
}

output "fichero" {
  value = local_file.saludo.filename
}
