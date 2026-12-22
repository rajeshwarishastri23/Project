variable "github_repo" {
  type        = string
  description = "GitHub repository as owner/name."
}

variable "oidc_provider_arn" {
  type        = string
  description = "ARN of the GitHub OIDC identity provider."
}

variable "state_bucket_arn" {
  type        = string
  description = "ARN of the Terraform state bucket."
}

variable "environments" {
  type        = list(string)
  description = "GitHub Environments that get apply and deploy roles."
  default     = ["dev", "staging", "prod"]
}

variable "apply_policy_arn" {
  type        = string
  description = "Managed policy attached to apply roles. Scope this down for real use."
  default     = "arn:aws:iam::aws:policy/PowerUserAccess"
}

variable "ecr_repository_arns" {
  type        = list(string)
  description = "ECR repositories deploy roles may pull from."
}
