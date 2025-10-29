# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example provider - this would depend on your cloud provider
    # For AWS, Azure, GCP, etc.
  }
}

# Virtual Machine resource (example for AWS)
resource "aws_instance" "vm" {
  ami           = "ami-0c55b159cbfafe1d0"  # Amazon Linux 2 AMI (us-east-1)
  instance_type = "t2.micro"
  
  tags = {
    Name = "random-vm-instance"
  }
  
  # Optional: specify security group
  # vpc_security_group_ids = ["sg-12345678"]
  
  # Optional: specify key pair for SSH access
  # key_name = "my-key-pair"
}

# Output the instance ID
output "instance_id" {
  value = aws_instance.vm.id
}

# Output the public IP
output "public_ip" {
  value = aws_instance.vm.public_ip
}