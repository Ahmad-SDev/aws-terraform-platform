variable "region" {
  description = "AWS region for this environment."
  type        = string
  default     = "eu-central-1"
}

variable "image" {
  description = "uptime-api image to deploy."
  type        = string
  default     = "ghcr.io/ahmad-sdev/uptime-api:main"
}

variable "certificate_arn" {
  description = "ACM certificate for HTTPS. Empty serves plain HTTP."
  type        = string
  default     = ""
}
