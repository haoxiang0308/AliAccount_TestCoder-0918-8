terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "us-east-1"
}

resource "random_id" "bucket_suffix" {
  byte_length = 4
}

resource "aws_s3_bucket" "example" {
  bucket = "my-unique-s3-bucket-${random_id.bucket_suffix.hex}"

  tags = {
    Name        = "My S3 Bucket"
    Environment = "Dev"
  }
}
