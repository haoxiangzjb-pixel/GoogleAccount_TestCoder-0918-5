# Define a provider (using null provider for demonstration since we don't have a specific resource)
terraform {
  required_providers {
    null = {
      source  = "hashicorp/null"
      version = "~> 3.2.0"
    }
  }
}

provider "null" {
  # Configuration options
}

# Create a null resource to simulate having an IP address
resource "null_resource" "example" {
}

# Define output for public IP (in a real scenario, this would come from an actual resource like aws_instance)
output "public_ip" {
  value = "203.0.113.1"  # Example IP - in real usage this would be from an actual resource
  description = "Public IP address"
}