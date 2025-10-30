# Define a Terraform output for the public IP
output "public_ip" {
  value       = var.public_ip_address
  description = "The public IP address"
  sensitive   = false
}

# Define a variable for the public IP address
variable "public_ip_address" {
  type        = string
  description = "The public IP address to output"
  default     = "203.0.113.1"  # Example IP address
}