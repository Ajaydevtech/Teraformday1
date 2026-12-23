
# VPC CHILD MODULE

module "vpc" {
  source = "./modules/vpc"

  vpc_cidr         = "10.0.0.0/16"
  subnet_cidr      = "10.0.1.0/24"
  availability_zone = "us-east-1a"
}

# EC2 CHILD MODULE

module "ec2" {
  source = "./modules/ec2"

  ami           = "ami-00be561c77abfcb70"
  instance_type = "t2.micro"

  # Passing output from VPC module
  subnet_id = module.vpc.subnet_id
}

# ROOT OUTPUTS

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "ec2_instance_id" {
  value = module.ec2.instance_id
}

output "ec2_public_ip" {
  value = module.ec2.public_ip
}
