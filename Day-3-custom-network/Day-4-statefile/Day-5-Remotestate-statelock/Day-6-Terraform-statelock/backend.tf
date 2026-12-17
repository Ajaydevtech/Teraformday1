terraform {
  backend "s3" {
    bucket = "day-5-bucket91"
    key    = "Day-6-Terraform-statelock/terraform.tfstate"
    encrypt        = true
    #use_lockfile     = true
    region = "us-east-1"
  }
}