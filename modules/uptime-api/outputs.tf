output "url" {
  description = "Public URL of the API."
  value       = "${var.certificate_arn == "" ? "http" : "https"}://${aws_lb.this.dns_name}"
}

output "cluster_name" {
  description = "ECS cluster name."
  value       = aws_ecs_cluster.this.name
}

output "log_group" {
  description = "CloudWatch log group for all containers."
  value       = aws_cloudwatch_log_group.this.name
}
