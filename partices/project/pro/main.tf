provider "aws" {
    region = "ap-southeast-2"
    
}

module "module1" {
  source = "../pro1/vpc"
  vpc_cidr = "10.0.0.0/24"
  pub_sub = "10.0.0.0/25"
  pri_sub = "10.0.0.128/25"
  
}

module "module2" {
  source = "../pro1/sg"
  vpc_id = module.module1.vpc_out
  
}

module "module3" {
  source = "../pro1/ec2"
  i_type = "t2.micro"
  sg_id = module.module2.sg_out
  subnet_id = module.module1.pub_sub
}
