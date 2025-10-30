# 定义AWS云资源的HCL代码

# 配置AWS提供者
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.0"
}

provider "aws" {
  region = var.aws_region
}

# 定义变量
variable "aws_region" {
  description = "AWS区域"
  type        = string
  default     = "us-west-2"
}

variable "instance_type" {
  description = "EC2实例类型"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI镜像ID"
  type        = string
  default     = "ami-0c02fb55956c7d316"  # Amazon Linux 2
}

# 创建VPC
resource "aws_vpc" "main" {
  cidr_block           = "10.0.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "main-vpc"
  }
}

# 创建子网
resource "aws_subnet" "public" {
  vpc_id                  = aws_vpc.main.id
  cidr_block              = "10.0.1.0/24"
  availability_zone       = "${var.aws_region}a"
  map_public_ip_on_launch = true

  tags = {
    Name = "public-subnet"
  }
}

# 创建互联网网关
resource "aws_internet_gateway" "main" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name = "main-igw"
  }
}

# 创建路由表
resource "aws_route_table" "public" {
  vpc_id = aws_vpc.main.id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.main.id
  }

  tags = {
    Name = "public-route-table"
  }
}

# 关联路由表到子网
resource "aws_route_table_association" "public" {
  subnet_id      = aws_subnet.public.id
  route_table_id = aws_route_table.public.id
}

# 创建安全组
resource "aws_security_group" "web" {
  name        = "web-sg"
  description = "安全组用于Web服务器"
  vpc_id      = aws_vpc.main.id

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 22
    to_port     = 22
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "web-security-group"
  }
}

# 创建EC2实例
resource "aws_instance" "web_server" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = aws_subnet.public.id
  vpc_security_group_ids = [aws_security_group.web.id]
  key_name               = var.key_name

  tags = {
    Name = "web-server-instance"
  }
}

# 定义输出
output "vpc_id" {
  description = "创建的VPC ID"
  value       = aws_vpc.main.id
}

output "subnet_id" {
  description = "创建的子网ID"
  value       = aws_subnet.public.id
}

output "security_group_id" {
  description = "创建的安全组ID"
  value       = aws_security_group.web.id
}

output "instance_id" {
  description = "创建的EC2实例ID"
  value       = aws_instance.web_server.id
}

output "instance_public_ip" {
  description = "EC2实例的公共IP"
  value       = aws_instance.web_server.public_ip
}

# 额外的变量
variable "key_name" {
  description = "EC2密钥对名称"
  type        = string
}