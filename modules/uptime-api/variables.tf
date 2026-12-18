variable "name" {
  description = "Prefix for resource names, for example uptime-staging."
  type        = string
}

variable "vpc_id" {
  description = "VPC to run in."
  type        = string
}

variable "public_subnet_ids" {
  description = "Subnets for the load balancer."
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Subnets for the tasks and the database."
  type        = list(string)
}

variable "image" {
  description = "Container image. A public GHCR image needs no pull credentials."
  type        = string
  default     = "ghcr.io/ahmad-sdev/uptime-api:main"
}

variable "api_desired_count" {
  description = "Number of API tasks."
  type        = number
  default     = 2
}

variable "check_interval_seconds" {
  description = "How often the worker checks every target."
  type        = number
  default     = 60
}

variable "certificate_arn" {
  description = "ACM certificate for HTTPS. Empty serves plain HTTP on port 80."
  type        = string
  default     = ""
}

variable "db_instance_class" {
  description = "RDS instance size."
  type        = string
  default     = "db.t4g.micro"
}

variable "db_multi_az" {
  description = "Run a standby database in a second AZ."
  type        = bool
  default     = false
}

variable "deletion_protection" {
  description = "Protect the load balancer and database from terraform destroy, and keep a final snapshot."
  type        = bool
  default     = false
}

variable "log_retention_days" {
  description = "CloudWatch log retention."
  type        = number
  default     = 14
}
