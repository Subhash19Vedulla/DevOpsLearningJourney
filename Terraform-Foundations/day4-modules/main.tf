terraform {
  required_version = ">= 1.5.0"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.35"
    }
  }
}

provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "minikube"
}

# Create two environment namespaces
resource "kubernetes_namespace" "dev" {
  metadata {
    name = "shop-dev"
  }
}

resource "kubernetes_namespace" "prod" {
  metadata {
    name = "shop-prod"
  }
}

# Call #1: Deploy 'catalog-api' to DEV (1 replica)
module "dev_catalog" {
  source = "./modules/microservice"

  service_name = "catalog-api"
  namespace    = kubernetes_namespace.dev.metadata[0].name
  environment  = "dev"
  replicas     = 1
}

# Call #2: Deploy 'catalog-api' to PROD (3 replicas for high availability)
module "prod_catalog" {
  source = "./modules/microservice"

  service_name = "catalog-api"
  namespace    = kubernetes_namespace.prod.metadata[0].name
  environment  = "prod"
  replicas     = 3
}

# Call #3: Deploy 'checkout-api' to PROD (2 replicas)
module "prod_checkout" {
  source = "./modules/microservice"

  service_name = "checkout-api"
  namespace    = kubernetes_namespace.prod.metadata[0].name
  environment  = "prod"
  replicas     = 2
}
