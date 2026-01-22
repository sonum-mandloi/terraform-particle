provider "aws" {
  region = "ap-southeast-2"
}

resource "aws_s3_bucket" "my_s3_bucket" {
  bucket = "remote-backend-statefile-22"
}

resource "aws_dynamodb_table" "my_dynamo_table" {
  name = "statefile_table"
  billing_mode = "PAY_PER_REQUEST"
  hash_key = "LockID"
  attribute {
    name ="LockID" 
    type = "S"
  }
  
}