variable "name" {
  type        = string
  description = "Name prefix."
}

variable "env" {
  type        = string
  description = "Environment name (dev, staging, prod). Used by Ansible inventory tags."
}

variable "vpc_id" {
  type        = string
  description = "VPC ID."
}

variable "private_subnet_ids" {
  type        = list(string)
  description = "Private subnets; hosts launch in the first."
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type."
  default     = "t3.micro"
}
