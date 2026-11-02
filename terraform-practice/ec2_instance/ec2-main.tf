provider "aws" {
  region = "us-east-1"
}

variable "Name" {
  type = list
  default = ["webserver", "appserver"] #name is iterated
  description = "Name of the instance"
}

resource "aws_instance" "example" {
  ami           = "ami-0567589d25e06853e"
  instance_type = "t2.micro"
  count = 2

  tags = {
    Name = var.Name[count.index]
  }
}