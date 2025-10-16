# Terraform configuration for a virtual machine

terraform {
  required_providers {
    # Example using AWS provider - adjust as needed for your infrastructure
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

# Define a virtual machine resource
resource "aws_instance" "web_server" {
  ami           = "ami-0c02fb55956c7d316"  # Amazon Linux 2 AMI (us-west-2 region)
  instance_type = "t3.micro"

  tags = {
    Name = "WebServer"
  }

  # Optional: Add key pair for SSH access
  # key_name = "my-key-pair"

  # Optional: Configure security group
  # vpc_security_group_ids = ["sg-12345678"]

  # Optional: Add user data script
  # user_data = base64encode(templatefile("user-data.sh", {}))
}