variable "env" {
  type        = string
  description = "Environment name."
}

variable "region" {
  type        = string
  description = "AWS region."
  default     = "us-east-1"
}

variable "vpc_cidr" {
  type        = string
  description = "VPC CIDR."
}

variable "azs" {
  type        = list(string)
  description = "Availability zones."
}

variable "kubernetes_version" {
  type        = string
  description = "EKS version."
}

variable "node_instance_types" {
  type        = list(string)
  description = "Node instance types."
}

variable "node_min_size" {
  type        = number
  description = "Min nodes."
}

variable "node_max_size" {
  type        = number
  description = "Max nodes."
}

variable "public_access_cidrs" {
  type        = list(string)
  description = "CIDRs allowed to reach a public API endpoint."
  default     = []
}

variable "admin_principal_arns" {
  type        = list(string)
  description = "Cluster admin IAM principals."
  default     = []
}
