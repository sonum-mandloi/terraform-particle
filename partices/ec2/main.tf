resource "aws_instance" "my-server" {
    instance_type = var.i_type
    ami= "ami-00a51cc7a8cd53e3f"
    security_groups=["default"] 
    key_name = "demo"
    tags = {
      name="my-demo"
    }
}