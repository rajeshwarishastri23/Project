variable "region" {
  type    = string
  default = "us-east-1"
}

variable "aws_profile" {
  type        = string
  description = "Named AWS CLI profile for the PERSONAL account."
}
