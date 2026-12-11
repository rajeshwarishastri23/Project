terraform {
  required_version = ">= 1.10"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

locals {
  sub_pr   = "repo:${var.github_repo}:pull_request"
  sub_main = "repo:${var.github_repo}:ref:refs/heads/main"
  sub_envs = { for e in var.environments : e => "repo:${var.github_repo}:environment:${e}" }
}

data "aws_iam_policy_document" "trust_pr" {
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type        = "Federated"
      identifiers = [var.oidc_provider_arn]
    }
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:sub"
      values   = [local.sub_pr]
    }
  }
}

data "aws_iam_policy_document" "trust_env" {
  for_each = local.sub_envs
  statement {
    actions = ["sts:AssumeRoleWithWebIdentity"]
    principals {
      type        = "Federated"
      identifiers = [var.oidc_provider_arn]
    }
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:aud"
      values   = ["sts.amazonaws.com"]
    }
    condition {
      test     = "StringEquals"
      variable = "token.actions.githubusercontent.com:sub"
      values   = [each.value]
    }
  }
}

# Read-only plan role for pull requests
resource "aws_iam_role" "plan" {
  name               = "github-tf-plan"
  assume_role_policy = data.aws_iam_policy_document.trust_pr.json
}

resource "aws_iam_role_policy_attachment" "plan_ro" {
  role       = aws_iam_role.plan.name
  policy_arn = "arn:aws:iam::aws:policy/ReadOnlyAccess"
}

resource "aws_iam_role_policy" "plan_state" {
  role = aws_iam_role.plan.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = ["s3:GetObject", "s3:PutObject", "s3:DeleteObject", "s3:ListBucket"]
      Resource = [var.state_bucket_arn, "${var.state_bucket_arn}/*"]
    }]
  })
}

# Per-environment apply roles, assumable only by that GitHub Environment
resource "aws_iam_role" "apply" {
  for_each           = local.sub_envs
  name               = "github-tf-apply-${each.key}"
  assume_role_policy = data.aws_iam_policy_document.trust_env[each.key].json
}

resource "aws_iam_role_policy_attachment" "apply" {
  for_each   = aws_iam_role.apply
  role       = each.value.name
  policy_arn = var.apply_policy_arn
}

# Per-environment deploy roles: ECR pull/push plus EKS describe only
resource "aws_iam_role" "deploy" {
  for_each           = local.sub_envs
  name               = "github-deploy-${each.key}"
  assume_role_policy = data.aws_iam_policy_document.trust_env[each.key].json
}

resource "aws_iam_role_policy" "deploy" {
  for_each = aws_iam_role.deploy
  role     = each.value.id
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["eks:DescribeCluster"]
        Resource = "*"
      },
      {
        Effect   = "Allow"
        Action   = ["ecr:GetAuthorizationToken"]
        Resource = "*"
      },
      {
        Effect   = "Allow"
        Action   = ["ecr:BatchGetImage", "ecr:GetDownloadUrlForLayer", "ecr:BatchCheckLayerAvailability"]
        Resource = var.ecr_repository_arns
      }
    ]
  })
}
