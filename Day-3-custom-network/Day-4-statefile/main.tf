
resource "aws_instance" "ajay-ec2" {
  ami           = "ami-077b05da33b42e8ba"
  instance_type = "t3.micro"
  subnet_id     = "subnet-02b115ca9fb0262c5"
  tags = {
    Name= "ajay-ec2"
  }

}

#### Creation of SG #######
resource "aws_security_group" "sg" {
  name        = "our-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = "vpc-0b805c705c3119239"

  ingress {
    from_port = 22
    to_port   = 22
    protocol  = "tcp"
    #ipv4_cidr_blocks = ["192.168.0.0/16"]
    cidr_blocks = ["0.0.0.0/0"]
  }

  ingress {
    from_port   = 80
    to_port     = 80
    protocol    = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1" #any protocol
    cidr_blocks = ["0.0.0.0/0"]
  }
}