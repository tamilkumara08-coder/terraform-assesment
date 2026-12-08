resource "aws_s3_bucket" "terraform_state" {
  bucket = "multi-instance-ec2-state"
}

resource "aws_dynamodb_table" "terraform_state_lock" {
  name         = "multi-instance-ec2-lock"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }
}
