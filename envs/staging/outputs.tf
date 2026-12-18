output "url" {
  description = "Public URL of the API."
  value       = module.uptime_api.url
}

output "cluster_name" {
  description = "ECS cluster name."
  value       = module.uptime_api.cluster_name
}

output "log_group" {
  description = "CloudWatch log group."
  value       = module.uptime_api.log_group
}
