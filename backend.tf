terraform {
  backend "s3" {
    bucket         = "kamranjaveed-terraform-state-bucket"
    key            = "prod/webserver/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "kamranjaveed-terraform-lock-table"
  }
}
