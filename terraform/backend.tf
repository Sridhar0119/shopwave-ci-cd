terraform {
  required_version = ">= 1.3.0"

  backend "s3" {
    bucket = "shopwave-terraform-state-222369475584-ap-southeast-1-an"
    key            = "eks/terraform.tfstate"
    region         = "ap-southeast-1"
    dynamodb_table = "terraform-lock"
  }
}