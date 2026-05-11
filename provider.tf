terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">= 5.25.0"
    }
  }

  backend "s3" {
    bucket = "vinay-remote"
    key    = "vpc-module-advanced"
    region = "us-east-1"
    dynamodb_table = "vpc_locking"
  }

  required_version = ">= 1.6.3"
}
provider "aws" {
  region = "us-east-1"
}