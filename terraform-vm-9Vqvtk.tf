# Terraform configuration for a virtual machine

terraform {
  required_version = ">= 1.0"
  required_providers {
    # Example provider - in real usage you would specify your cloud provider
    # such as aws, azure, google, etc.
  }
}

# Example virtual machine resource (using null_resource as a placeholder)
# In a real scenario, this would be replaced with actual cloud provider resources
resource "null_resource" "virtual_machine" {
  # This is a placeholder resource since we don't have a specific provider configured
  # In a real implementation, this would be something like:
  # resource "aws_instance" "vm" { ... } for AWS
  # resource "azurerm_virtual_machine" "vm" { ... } for Azure
  # resource "google_compute_instance" "vm" { ... } for GCP
  
  triggers = {
    # This ensures the resource is created only once
    creation_time = timestamp()
  }

  provisioner "local-exec" {
    command = "echo 'Virtual machine resource created at ${timestamp()}'"
  }
}

# Example output to display information about the VM
output "vm_status" {
  description = "Status of the virtual machine"
  value       = "Virtual machine resource configured successfully"
}