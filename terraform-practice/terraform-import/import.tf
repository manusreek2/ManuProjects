provider "aws" {
  region = "us-east-1"
}

import {
  id = "sg-0317b77152a90b106"
  to = aws_security_group.sg1
}