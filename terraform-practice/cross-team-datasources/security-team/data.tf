data "terraform_remote_state" "vpc" {
  backend = "s3"

  config = {
    bucket = "tf-bb-bkt"
    key    = "my-terraform.tfstate"
    region = "us-east-1"
  }
}
