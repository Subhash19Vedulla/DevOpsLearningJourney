variable "service_name" {
  description = "Name of the microservice"
  type        = string
}

variable "namespace" {
  description = "Target Kubernetes namespace"
  type        = string
}

variable "image" {
  description = "Container image with tag"
  type        = string
  default     = "nginx:1.27-alpine"
}

variable "replicas" {
  description = "Number of pod replicas"
  type        = number
  default     = 1
}

variable "container_port" {
  description = "Port exposed by the container"
  type        = number
  default     = 80
}

variable "environment" {
  description = "Environment label (dev, staging, prod)"
  type        = string
}
