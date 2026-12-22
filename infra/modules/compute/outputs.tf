output "instance_ids" {
  value       = { for k, i in aws_instance.host : k => i.id }
  description = "Instance IDs by role."
}
