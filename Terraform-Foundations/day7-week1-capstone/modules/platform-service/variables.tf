variable "service_name" {
  description = "Name of the microservice"
  type        = string
}

variable "namespace" {
  description = "Target Kubernetes namespace"
  type        = string
}

variable "environment" {
  description = "Deployment environment (dev, prod)"
  type        = string
}

variable "image" {
  description = "Pinned container image with tag"
  type        = string
}

variable "replicas" {
  description = "Initial replica count"
  type        = number
  default     = 1
}

variable "container_port" {
  description = "Container listening port"
  type        = number
  default     = 80
}

variable "env_vars" {
  description = "Map of environment variables injected dynamically"
  type        = map(string)
  default     = {}
}
