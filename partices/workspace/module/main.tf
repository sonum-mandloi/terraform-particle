provider "aws" {
  region = "ap-southeast-2"
}

module "module1" {
  source = "../ec2"
  i_type = ["c7i-flex.large","t3.micro","t3.small"]
  c_type = "3"
}

module "module2" {
  source = "../s3"
  b_name = "bucket-by-terraform-21"
}

terraform {
  backend "s3" {
    backet = "bucket-by-terraform-21"
    region = "ap-southeast-2"
    key = "workspace.state"
  }

}