terraform {
  required_version = ">= 1.5"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "availableinv-tfstate-372806410594"
    key            = "availableinv/terraform.tfstate"
    region         = "us-east-1"
    profile        = "aws-10"
    dynamodb_table = "availableinv-tflock"
    encrypt        = true
  }
}

provider "aws" {
  region  = var.aws_region
  profile = var.aws_profile

  default_tags {
    tags = {
      app        = var.app_name
      managed-by = "terraform"
    }
  }
}
