# Terraform configuration for a virtual machine

resource "aws_instance" "example_vm" {
  ami           = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t3.micro"
  
  tags = {
    Name = "example-vm"
  }
}

# Optional: Define variables for flexibility
variable "instance_type" {
  description = "Instance type for the VM"
  type        = string
  default     = "t3.micro"
}

variable "vm_name" {
  description = "Name tag for the VM"
  type        = string
  default     = "example-vm"
}