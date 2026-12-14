variable "app_env_vars" {
  description = "Map of environment variables to inject into the container dynamically"
  type        = map(string)
  default = {
    APP_ENV      = "production"
    LOG_FORMAT   = "json"
    METRICS_PORT = "9090"
    REGION       = "ap-south-1"
  }
}

variable "container_ports" {
  description = "List of ports to expose on the container"
  type = list(object({
    name          = string
    containerPort = number
  }))
  default = [
    { name = "http", containerPort = 80 },
    { name = "metrics", containerPort = 9090 }
  ]
}
