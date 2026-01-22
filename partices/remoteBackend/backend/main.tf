provider "aws" {
  region = "ap-southeast-2"
}

terraform {
  backend "s3" {
    bucket = "remote-backend-statefile-22"
    key = "terraform.tfstate"
    region = "ap-southeast-2"
    dynamodb_table = "statefile_table"

  }
}