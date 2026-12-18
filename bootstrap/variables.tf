variable "region" {
  description = "Region for the state bucket. The environments can live in other regions."
  type        = string
  default     = "eu-central-1"
}

variable "github_repository" {
  description = "Repository allowed to assume the CI roles, as owner/name."
  type        = string
  default     = "Ahmad-SDev/aws-terraform-platform"
}
