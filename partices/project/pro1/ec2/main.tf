resource "aws_instance" "my-server" {
  instance_type = var.i_type
  ami= var.ami
  vpc_security_group_ids = [var.sg_id]
  key_name = var.k_name
  tags = {
    Name= "my_server"
  }
  subnet_id = var.subnet_id
}