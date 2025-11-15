# Example Terraform to create an S3 bucket (AWS provider must be configured)
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 4.0"
    }
  }
}

provider "aws" {
  region = var.region
}

resource "aws_s3_bucket" "demo_bucket" {
  bucket = "vishnu-demo-bucket-123456789"
  acl    = "private"
}

variable "region" {
  type    = string
  default = "us-east-1"
}