terraform {
  backend "s3" {
    bucket         = "swapnil-terraform-state-project"
    key            = "3tier/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-table"
  }
}


