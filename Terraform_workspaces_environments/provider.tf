terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "6.72.0"
    }
  }

  
  backend "s3" {
    bucket       = "terraform-workspace-test-validate"
    key          = "terraform.tfstate" # Path inside the bucket
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true # Native S3 state locking (Terraform v1.9.0+)
  
}

}

provider "aws" {
  region = "us-east-1"
}