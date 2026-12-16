terraform {
  backend "s3" {
    bucket = "praba-02"
    key    = "Day-5-Remotestate-statelock/terraform.tfstate"
    region = "us-east-1"
  }
}