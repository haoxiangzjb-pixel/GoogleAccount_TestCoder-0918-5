# Terraform configuration for a virtual machine

terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = var.aws_region
}

# Create a VPC
resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "main-vpc"
  }
}

# Create an internet gateway
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main-internet-gateway"
  }
}

# Create a subnet
resource "aws_subnet" "main" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true

  tags = {
    Name = "main-subnet"
  }
}

# Create a security group
resource "aws_security_group" "vm_security_group" {
  name_prefix = "vm-sg-"
  description = "Allow inbound traffic for the VM"
  vpc_id      = aws_vpc.main.id

  # Allow SSH access from anywhere
  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow HTTP access from anywhere
  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow HTTPS access from anywhere
  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  # Allow all outbound traffic
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "vm-security-group"
  }
}

# Create the virtual machine (EC2 instance)
resource "aws_instance" "vm" {
  ami                         = var.ami_id
  instance_type               = var.instance_type
  key_name                    = var.key_pair_name
  subnet_id                   = aws_subnet.main.id
  vpc_security_group_ids      = [aws_security_group.vm_security_group.id]
  associate_public_ip_address = true

  tags = {
    Name = var.vm_name
  }

  # Optional: User data script to run on instance startup
  user_data = base64encode(<<EOF
#!/bin/bash
echo "Hello, World! This is my Terraform-managed VM."
EOF
  )
}

# Define variables
variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "us-east-1"
}

variable "availability_zone" {
  description = "Availability zone for the subnet"
  type        = string
  default     = "us-east-1a"
}

variable "ami_id" {
  description = "AMI ID for the VM"
  type        = string
  default     = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI
}

variable "instance_type" {
  description = "Instance type for the VM"
  type        = string
  default     = "t2.micro"
}

variable "key_pair_name" {
  description = "Name of the AWS key pair for SSH access"
  type        = string
}

variable "vm_name" {
  description = "Name tag for the VM"
  type        = string
  default     = "terraform-vm"
}

# Output the public IP of the VM
output "vm_public_ip" {
  description = "Public IP address of the VM"
  value       = aws_instance.vm.public_ip
}

# Output the public DNS of the VM
output "vm_public_dns" {
  description = "Public DNS name of the VM"
  value       = aws_instance.vm.public_dns
}