variable "region" {
  type    = string
  default = "us-east-1"
}

variable "aws_profile" {
  type        = string
  description = "Named AWS CLI profile for the PERSONAL account."
}

variable "github_repo" {
  type        = string
  description = "GitHub repository allowed to assume roles, as owner/name."
  default     = "rajeshwarishastri23/Project"
}
