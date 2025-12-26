//This is the code for VPC

resource "aws_vpc" "my-vpc" {
  cidr_block = "10.0.0.0/16" // Class B 65k

  tags = {
    Name = "Terraform-Vpc"
    env  = "Dev"
  }
}

// Internet gateway

resource "aws_internet_gateway" "gw" {
  vpc_id = aws_vpc.my-vpc.id

  tags = {
    Name = "Terraform-IGW"
  }
}

//public subnet creation

resource "aws_subnet" "public1" {
  vpc_id            = aws_vpc.my-vpc.id
  cidr_block        = "10.0.1.0/24" // class C 254 Ips
  availability_zone = "us-east-1a"


  tags = {
    Name = "Terraform-public-sub-1"
  }
}

resource "aws_subnet" "public2" {
  vpc_id     = aws_vpc.my-vpc.id
  cidr_block = "10.0.2.0/24" // class C 254 Ips

  tags = {
    Name = "Terraform-public-sub-2"
  }
}

//private subnet creation

resource "aws_subnet" "private1" {
  vpc_id            = aws_vpc.my-vpc.id
  cidr_block        = "10.0.3.0/24" // class C 254 Ips
  availability_zone = "us-east-1a"


  tags = {
    Name = "Terraform-private-sub-1"
  }
}

resource "aws_subnet" "private2" {
  vpc_id     = aws_vpc.my-vpc.id
  cidr_block = "10.0.4.0/24" // class C 254 Ips

  tags = {
    Name = "Terraform-private-sub-2"
  }
}
