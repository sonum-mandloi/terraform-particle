provider "aws" {
  region = "ap-southeast-2"

}

resource "aws_instance" "my_server" {
       instance_type = "t3.micro"
       ami = "ami-00a51cc7a8cd53e3f"
       security_groups = ["default"]
       key_name = "sydney"
       tags = {
        Name = "server"
        }
}