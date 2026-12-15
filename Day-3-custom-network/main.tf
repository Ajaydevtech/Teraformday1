## creation of vpc ##
resource "aws_vpc" "ajay" {
    cidr_block = "10.0.0.0/16"
    tags = {
        Name = "ajay"
    }
}

### creation of subnets ##
resource "aws_subnet" "pub-sub-1" {
    cidr_block = "10.0.0.0/24"
    vpc_id = aws_vpc.ajay.id
    tags = {
        Name = "pub-sub-1"
    }
}

resource "aws_subnet" "pvr-sub-1" {
    cidr_block = "10.0.1.0/24"
    vpc_id = aws_vpc.ajay.id
    availability_zone = "us-east-1a"

    tags = {
        Name = "pvt-sub-1"
    }

}

## creation of internet gateway ##
resource "aws_internet_gateway" "igw" {
    vpc_id = aws_vpc.ajay.id
}

### creation of route table ##
resource "aws_route_table" "rt" {
    vpc_id = aws_vpc.ajay.id
    route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.igw.id
    }

}

#### association of route table with subnet ##
resource "aws_route_table_association" "rta" {
    subnet_id = aws_subnet.pub-sub-1.id
    route_table_id = aws_route_table.rt.id
}

#### Creation of SG #######
resource "aws_security_group" "sg" {
  name        = "custom-sg"
  description = "Allow SSH and HTTP"
  vpc_id      = aws_vpc.ajay.id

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


#### creation of server #####

resource "aws_instance" "ec2-dev" {
ami = "ami-077b05da33b42e8ba"
instance_type = "t3.micro"
subnet_id = aws_subnet.pub-sub-1.id
vpc_security_group_ids = [ aws_security_group.sg.id ]

  
}

resource "aws_s3_bucket" "ajay-s33" {
    bucket = "ajay-s3-bucket-9100"
  
}