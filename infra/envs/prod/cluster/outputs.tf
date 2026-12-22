output "cluster_name" {
  value       = module.cluster.cluster_name
  description = "Cluster name."
}

output "ecr_repository_arns" {
  value       = module.registry.repository_arns
  description = "ECR ARNs."
}
