variable "repositories" {
  type        = list(string)
  description = "ECR repository names to create."
  validation {
    condition     = length(var.repositories) > 0
    error_message = "At least one repository is required."
  }
}

variable "keep_tagged" {
  type        = number
  description = "Number of tagged images to retain per repository."
  default     = 20
}
