provider "aws" {
  region = "us-east-1"
}

variable instance_type {
  type = string
  default = "production"
}

variable "region" {
  default = "ap-south-1"
}

resource "aws_instance" "example" {
  ami           = "ami-0567589d25e06853e"
  instance_type = var.instance_type == "development" && var.region == "ap-south-1" ? "t2.micro" : "t2.large"

  tags = {
    Name = "example-instance"
  }
}