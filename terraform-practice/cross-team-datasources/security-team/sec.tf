provider "aws" {
  region = "us-east-1"
}

resource "aws_security_group" "sg1" {
  name        = "my-sg-group"
}

resource "aws_security_group_rule" "sg_rule" {
  type              = "ingress"
  security_group_id = aws_security_group.sg1.id

  from_port = 80
  to_port   = 80
  protocol  = "tcp"

  cidr_blocks = [
    "${data.terraform_remote_state.vpc.outputs.eip}/32"
  ]
}