resource "aws_instance" "my-server" {
  for_each = var.i_type
  instance_type = each.value
  # instance_type = terraform.workspace == "dev" ? var.i_type : "t3.micro"
  # count = terraform.workspace == "dev" ? var.c_type : "2"
  ami = "ami-00a51cc7a8cd53e3f"
  security_groups = ["default"]
  key_name = "sydney"
  tags = {
    Name = terraform.workspace == "dev" ? each.value : "demo"
  }
}