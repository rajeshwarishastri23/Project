output "plan_role_arn" {
  value       = aws_iam_role.plan.arn
  description = "Read-only plan role for pull requests."
}

output "apply_role_arns" {
  value       = { for k, r in aws_iam_role.apply : k => r.arn }
  description = "Apply role ARNs by environment."
}

output "deploy_role_arns" {
  value       = { for k, r in aws_iam_role.deploy : k => r.arn }
  description = "Deploy role ARNs by environment."
}
