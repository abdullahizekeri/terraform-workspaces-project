terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "my-project-tf-state-123"  # CHANGE THIS to your unique bucket name
    key            = "multi-env-project/terraform.tfstate"
    region         = "us-east-1"
    encrypt        = true
    dynamodb_table = "terraform-lock-table"     # Recommended for state locking
  }
}

provider "aws" {
  region = "us-east-1"
}