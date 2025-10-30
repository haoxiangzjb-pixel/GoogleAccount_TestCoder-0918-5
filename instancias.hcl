variable "instancias" {
  description = "Lista de instancias"
  type        = list(object({
    nombre      = string
    tipo        = string
    ubicacion   = string
  }))
  default = [
    {
      nombre    = "instancia-1"
      tipo      = "t2.micro"
      ubicacion = "us-east-1a"
    },
    {
      nombre    = "instancia-2"
      tipo      = "t2.small"
      ubicacion = "us-east-1b"
    },
    {
      nombre    = "instancia-3"
      tipo      = "t2.medium"
      ubicacion = "us-west-2a"
    }
  ]
}