resource "aws_vpc" "My-vpc" {
  cidr_block = var.vpc_cidr
  tags={
    Name= "my-vpc"
  }
}

resource "aws_subnet" "pub_subnet" {
    vpc_id = aws_vpc.My-vpc.id
    cidr_block= var.pub_sub
    tags = {
      Name= "public_subnet"
    }

}

resource "aws_subnet" "pri_subnet" {
  vpc_id= aws_vpc.My-vpc.id
  cidr_block= var.pri_sub
  tags = {
    Name="private_subnet"
  }
}

resource "aws_internet_gateway" "my_igw" {
  vpc_id = aws_vpc.My-vpc.id
}

resource "aws_default_route_table" "My_tb" {
      default_route_table_id = aws_vpc.My-vpc.default_route_table_id
      route {
        cidr_block = "0.0.0.0/0"
        gateway_id = aws_internet_gateway.my_igw.id
        }
      
      }
      