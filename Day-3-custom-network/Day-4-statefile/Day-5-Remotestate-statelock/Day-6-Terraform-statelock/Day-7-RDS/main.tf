terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

locals {
  subnet_cidrs = ["10.70.1.0/24", "10.70.2.0/24"]
  availability_zones = [
    "${var.aws_region}a",
    "${var.aws_region}b",
  ]
}

resource "aws_vpc" "rds" {
  cidr_block           = "10.70.0.0/16"
  enable_dns_hostnames = true
  enable_dns_support   = true

  tags = {
    Name = "${var.name}-vpc"
  }
}

resource "aws_subnet" "rds" {
  count                   = length(local.subnet_cidrs)
  vpc_id                  = aws_vpc.rds.id
  cidr_block              = local.subnet_cidrs[count.index]
  availability_zone       = local.availability_zones[count.index]
  map_public_ip_on_launch = false

  tags = {
    Name = "${var.name}-private-${count.index + 1}"
  }
}

resource "aws_db_subnet_group" "rds" {
  name       = "${var.name}-subnets"
  subnet_ids = aws_subnet.rds[*].id

  tags = {
    Name = "${var.name}-subnets"
  }
}

resource "aws_security_group" "rds" {
  name        = "${var.name}-mysql"
  description = "Allow MySQL access from inside the RDS VPC only"
  vpc_id      = aws_vpc.rds.id

  ingress {
    description = "MySQL from inside the VPC"
    from_port   = 3306
    to_port     = 3306
    protocol    = "tcp"
    cidr_blocks = [aws_vpc.rds.cidr_block]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name = "${var.name}-mysql"
  }
}

resource "aws_db_instance" "mysql" {
  identifier                  = var.name
  engine                      = "mysql"
  engine_version              = var.mysql_engine_version
  instance_class              = var.instance_class
  allocated_storage           = 20
  max_allocated_storage       = 100
  storage_type                = "gp3"
  storage_encrypted           = true
  db_name                     = var.database_name
  username                    = var.master_username
  manage_master_user_password = true
  db_subnet_group_name        = aws_db_subnet_group.rds.name
  vpc_security_group_ids      = [aws_security_group.rds.id]
  publicly_accessible         = false
  multi_az                    = false
  backup_retention_period     = 1
  auto_minor_version_upgrade  = true
  deletion_protection         = false
  skip_final_snapshot         = true

  tags = {
    Name = var.name
  }
}
