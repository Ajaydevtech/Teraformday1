resource "aws_vpc" "name" {
  cidr_block = var.cidr
  tags = {
    Name = var.ajay
  }
}


resource "aws_subnet" "new" {
  vpc_id            = aws_vpc.dev.id
  cidr_block        = "10.0.0.0/25"
}

resource "aws_vpc" "dev" {
  cidr_block = var.cidr
  tags = {
    Name = "ajay"
  }
}