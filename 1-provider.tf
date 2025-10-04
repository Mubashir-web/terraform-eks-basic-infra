provider "aws" {
  region = local.region
}
terraform {
  backend "s3" {
    bucket       = "muccii-terra"
    key          = "terraformstate"
    region       = "us-east-1"
    use_lockfile = true
  }
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.49"
    }
  }
}