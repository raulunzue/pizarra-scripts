#!/usr/bin/env bash
# Terraform: conceptos y comandos básicos
# Entrada: https://www.maquinasvirtuales.eu/pizarra/automatizacion/02-terraform-conceptos-y-comandos.html
# Ejemplo didáctico: léelo y adáptalo antes de usarlo, y solo en equipos que administres.
# Son órdenes para ir una a una. Este fichero no hace nada si lo ejecutas entero.
return 0 2>/dev/null || exit 0

# Inicializar el directorio de trabajo y descargar los providers
terraform init

# Ver qué cambios se realizarían sin aplicarlos todavía
terraform plan

# Aplicar los cambios de forma definitiva
terraform apply

# Corregir el formato del código automáticamente
terraform fmt

# Comprobar la sintaxis y la coherencia del código
terraform validate
# Ver qué recursos tiene en el estado
terraform state list
# Borrar toda la infraestructura gestionada por este proyecto (¡cuidado!)
terraform destroy
