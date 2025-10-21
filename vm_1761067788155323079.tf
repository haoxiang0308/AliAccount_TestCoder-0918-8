# Terraform configuration for a virtual machine resource

resource "null_resource" "virtual_machine" {
  # This is a placeholder resource since no specific cloud provider was specified
  # In a real scenario, this would be something like:
  # resource "aws_instance" "vm" {
  #   ami           = "ami-0c55b159cbfafe1d0"
  #   instance_type = "t2.micro"
  # }
  # 
  # Or for Azure:
  # resource "azurerm_virtual_machine" "vm" {
  #   name = "my-vm"
  #   # ... other configuration
  # }
  #
  # Or for Google Cloud:
  # resource "google_compute_instance" "vm" {
  #   name         = "my-vm"
  #   # ... other configuration
  # }

  triggers = {
    always_run = "${timestamp()}"
  }

  provisioner "local-exec" {
    command = "echo 'Virtual machine configuration created'"
  }
}

# Output the resource ID
output "vm_id" {
  value = null_resource.virtual_machine.id
}