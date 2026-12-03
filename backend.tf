terraform {
  backend "s3" {
    bucket         = "project11devops"
    region         = "us-east-1"
    key            = "DevOps-Project-11/terraform.tfstate"
    dynamodb_table = "Lock-Files"
    encrypt        = true
    use_lockfile =   true
  }
  required_version = ">= 1.0.0"
  required_providers {
    aws = {
      version = ">= 5.0.0"
      source  = "hashicorp/aws"
    }
  }
}
