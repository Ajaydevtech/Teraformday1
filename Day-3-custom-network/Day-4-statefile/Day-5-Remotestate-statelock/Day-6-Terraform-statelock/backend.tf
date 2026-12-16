terraform {
  backend "s3" {
    bucket = "day-5-bucket91"
    key    = "Day-6-Terraform-statelock/terraform.tfstate"
    region = "us-east-1"
  }
}