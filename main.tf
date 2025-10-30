# Define el proveedor de Terraform (usaremos null para propósitos de simulación)
terraform {
  required_providers {
    null = {
      source = "hashicorp/null"
    }
    random = {
      source = "hashicorp/random"
    }
    local = {
      source = "hashicorp/local"
    }
  }
}

# Genera un ID aleatorio para el nombre del archivo
resource "random_id" "archivo_salida" {
  byte_length = 8
}

# Simula una IP pública (normalmente esto vendría de un recurso como aws_instance)
# Usaremos una variable local para representarla
locals {
  ip_publica = "192.0.2.1" # IP de ejemplo
}

# Define la salida de la IP pública
output "ip_publica" {
  value = local.ip_publica
  description = "IP pública simulada"
}

# Crea un archivo local con el nombre aleatorio y guarda la IP
resource "local_file" "salida_ip" {
  content  = local.ip_publica
  filename = "${path.module}/ip_publica_${random_id.archivo_salida.hex}.txt"
}