# Lista de instancias en HCL (Terraform)

variable "instances" {
  description = "Lista de instancias a crear"
  type = list(object({
    name         = string
    instance_type = string
    ami_id       = string
    subnet_id    = string
  }))

  default = [
    {
      name         = "web-server-1"
      instance_type = "t3.micro"
      ami_id       = "ami-0c55b159cbfafe1f0"
      subnet_id    = "subnet-12345678"
    },
    {
      name         = "web-server-2"
      instance_type = "t3.small"
      ami_id       = "ami-0c55b159cbfafe1f0"
      subnet_id    = "subnet-87654321"
    },
    {
      name         = "app-server-1"
      instance_type = "t3.medium"
      ami_id       = "ami-0c55b159cbfafe1f0"
      subnet_id    = "subnet-11223344"
    }
  ]
}

resource "aws_instance" "multiple_instances" {
  for_each = { for idx, inst in var.instances : inst.name => inst }

  ami           = each.value.ami_id
  instance_type = each.value.instance_type
  subnet_id     = each.value.subnet_id

  tags = {
    Name = each.value.name
  }
}
