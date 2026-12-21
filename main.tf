terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = "ap-southeast-1"
}

resource "aws_vpc" "pim_test" {
  cidr_block           = "10.10.0.0/16"
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name = "pim-abl-test-vpc"
  }
}

resource "aws_subnet" "private" {
  vpc_id                  = aws_vpc.pim_test.id
  cidr_block              = "10.10.1.0/24"
  map_public_ip_on_launch = false

  tags = {
    Name = "pim-abl-private-subnet"
  }
}

resource "aws_security_group" "restricted" {
  name        = "pim-abl-test-sg"
  description = "Restricted test security group"
  vpc_id      = aws_vpc.pim_test.id

  ingress {
    description = "Internal HTTPS"
    from_port   = 443
    to_port     = 443
    protocol    = "tcp"
    cidr_blocks = ["10.10.0.0/16"]
  }
}
