# Terraform en tu infraestructura: Proxmox, Hyper-V y Docker
# Entrada: https://www.maquinasvirtuales.eu/pizarra/automatizacion/03-terraform-en-tu-infraestructura.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.

terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {}

resource "docker_image" "nginx" {
  name         = "nginx:latest"
  keep_locally = false
}

resource "docker_container" "nginx" {
  image = docker_image.nginx.image_id
  name  = "mi-servidor-web"
}
