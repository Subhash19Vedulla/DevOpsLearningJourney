variable "environment" {
  description = "Deployment environment name (e.g., dev, staging, prod)"
  type        = string
  default     = "dev"
}

variable "app_name" {
  description = "Name of the application"
  type        = string
  default     = "web-portal"
}

variable "replica_count" {
  description = "Number of pod replicas to run"
  type        = number
  default     = 1
}

variable "image_tag" {
  description = "Nginx container image tag"
  type        = string
  default     = "1.27-alpine"
}
