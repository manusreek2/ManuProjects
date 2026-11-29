
terraform {
  backend "s3" {
    bucket         = "tf-bb-bkt"
    key            = "my-terraform.tfstate"
    region         = "us-east-1"
  }
}