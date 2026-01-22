output "vpc_out" {
  value= aws_vpc.My-vpc.id
}

output "pub_sub" {
  value= aws_subnet.pub_subnet.id
}

output "pri_sub" {
  value = aws_subnet.pri_subnet.id
  
}