variable "services" {
  description = "Catalog of microservices to deploy per environment"
  type = map(object({
    image         = string
    dev_replicas  = number
    prod_replicas = number
    env_vars      = map(string)
  }))

  default = {
    user-service = {
      image         = "nginx:1.27-alpine"
      dev_replicas  = 1
      prod_replicas = 3
      env_vars = {
        LOG_LEVEL = "INFO"
        DB_HOST   = "postgres-users.internal"
      }
    }
    order-service = {
      image         = "nginx:1.27-alpine"
      dev_replicas  = 1
      prod_replicas = 2
      env_vars = {
        LOG_LEVEL = "WARN"
        QUEUE_URL = "rabbitmq-orders.internal"
      }
    }
  }
}
