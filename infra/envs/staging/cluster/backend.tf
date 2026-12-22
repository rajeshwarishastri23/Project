terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    # Bucket created by infra/bootstrap. Pass the account-specific name at init:
    #   terraform init -backend-config="bucket=platform-tfstate-<ACCOUNT_ID>"
    key          = "envs/staging/cluster/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = var.region
  default_tags {
    tags = {
      Project = "platform"
      Env     = var.env
      Stack   = "cluster"
    }
  }
}
