terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  backend "s3" {
    key          = "global/iam/terraform.tfstate"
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
      Stack   = "global-iam"
    }
  }
}

data "aws_caller_identity" "me" {}

module "iam" {
  source              = "../../modules/iam"
  github_repo         = var.github_repo
  oidc_provider_arn   = "arn:aws:iam::${data.aws_caller_identity.me.account_id}:oidc-provider/token.actions.githubusercontent.com"
  state_bucket_arn    = "arn:aws:s3:::platform-tfstate-${data.aws_caller_identity.me.account_id}"
  ecr_repository_arns = ["arn:aws:ecr:${var.region}:${data.aws_caller_identity.me.account_id}:repository/myapp"]
}
