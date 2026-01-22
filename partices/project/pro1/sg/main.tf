resource "aws_security_group" "My_sg" {
  name= "my-sg"
  description = "port ssh open"
  vpc_id = var.vpc_id
  tags = {
    Name="my_security"
  }
  ingress {

    from_port = 22
    to_port = 22
    protocol= "TCP"
    cidr_blocks=["0.0.0.0/0"] 
  }
}