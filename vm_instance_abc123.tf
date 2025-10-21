# Terraform configuration for an AWS EC2 virtual machine

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS provider
provider "aws" {
  region = var.aws_region
}

# Virtual Machine (EC2 Instance)
resource "aws_instance" "web_server" {
  ami           = var.ami_id
  instance_type = var.instance_type

  # Optional: Add a name tag
  tags = {
    Name = var.vm_name
  }

  # Optional: Security group configuration
  vpc_security_group_ids = [aws_security_group.vm_security_group.id]

  # Optional: Key pair for SSH access
  key_name = var.key_pair_name

  # User data script to run on instance startup
  user_data = <<-EOF
              #!/bin/bash
              apt-get update
              apt-get install -y nginx
              systemctl start nginx
              systemctl enable nginx
              echo "Virtual machine setup complete" > /var/log/vm_setup.log
              EOF
}

# Security group for the VM
resource "aws_security_group" "vm_security_group" {
  name_prefix = "${var.vm_name}-sg"

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

# Variables for the configuration
variable "aws_region" {
  description = "AWS region for the VM"
  type        = string
  default     = "us-west-2"
}

variable "ami_id" {
  description = "ID of the AMI to use for the VM"
  type        = string
  default     = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI
}

variable "instance_type" {
  description = "Type of the EC2 instance"
  type        = string
  default     = "t2.micro"
}

variable "vm_name" {
  description = "Name of the virtual machine"
  type        = string
  default     = "web-server-vm"
}

variable "key_pair_name" {
  description = "Name of the AWS key pair for SSH access"
  type        = string
  default     = ""
}

# Output the VM details
output "vm_public_ip" {
  description = "Public IP address of the VM"
  value       = aws_instance.web_server.public_ip
}

output "vm_private_ip" {
  description = "Private IP address of the VM"
  value       = aws_instance.web_server.private_ip
}

output "vm_id" {
  description = "ID of the VM instance"
  value       = aws_instance.web_server.id
}

output "vm_security_group_id" {
  description = "ID of the security group"
  value       = aws_security_group.vm_security_group.id
}