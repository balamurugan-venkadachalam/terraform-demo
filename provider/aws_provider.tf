terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

# Configure the AWS Provider
provider "aws" {
  region = "us-east-1"
}

# Create a VPC
resource "aws_vpc" "Lab_VPC" {
  cidr_block = "10.0.0.0/16"

  tags = {
    Name = "Lab_VPC"
  }
}

resource "aws_subnet" "main" {
  vpc_id     = aws_vpc.Lab_VPC.id
  cidr_block = "10.0.2.0/24"

  tags = {
    Name = "Main"
  }
}

resource "aws_s3_bucket" "Lab_Bucket" {
  bucket = "my-tf-test-bucket-2026abc"

  tags = {
    Name        = "My bucket"
    Environment = "Dev"
  }
}


resource "aws_eip" "Lap_EIP" {
  instance = aws_instance.myec2.id
  domain   = "vpc"
}


resource "aws_instance" "myec2" {
  ami           = "resolve:ssm:/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
  instance_type = "t3.micro"

  tags = {
    Name = "HelloWorld"
  }

  depends_on = [ aws_s3_bucket.Lab_Bucket ]
}

resource "random_password" "password" {
  length           = 16
  special          = true
  override_special = "!#$%&*()-_=+[]{}<>:?"
}

resource "aws_db_instance" "example" {
  instance_class    = "db.t3.micro"
  allocated_storage = 64
  engine            = "mysql"
  username          = "someone"
  password          = random_password.password.result
}

output "Mysql_password" {
    value = random_password.password.result
    sensitive = true
}

output "My_resource" {
 value = aws_instance.myec2.id
}