terraform {
  backend "s3" {
    bucket         = "multi-instance-ec2-state"
    key            = "multi-instance-ec2/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "multi-instance-ec2-lock"
    use_lockfile   = true
    encrypt        = true
  }
}
