variable "environment" {
  description = "Target environment (e.g., dev, prod)"
  type        = string
  default     = "dev"
}

variable "microservices" {
  description = "Map of microservices to deploy with their replica count and image"
  type = map(object({
    replicas = number
    image    = string
    port     = number
  }))

  default = {
    auth-service = {
      replicas = 2
      image    = "nginx:1.27-alpine"
      port     = 80
    }
    orders-service = {
      replicas = 1
      image    = "nginx:1.27-alpine"
      port     = 80
    }
    payments-service = {
      replicas = 2
      image    = "nginx:1.27-alpine"
      port     = 80
    }
  }
}
