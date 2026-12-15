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

locals {
  env = terraform.workspace == "default" ? "dev" : terraform.workspace
}

resource "kubernetes_namespace" "platform" {
  metadata {
    name = "fintech-${local.env}"
    labels = {
      environment = local.env
      managed-by  = "terraform"
    }
  }
}

resource "kubernetes_resource_quota" "env_quota" {
  metadata {
    name      = "namespace-quota"
    namespace = kubernetes_namespace.platform.metadata[0].name
  }

  spec {
    hard = {
      pods = local.env == "prod" ? "20" : "6"
    }
  }
}

# Loop over the entire reusable child module!
module "microservices" {
  for_each = var.services
  source   = "./modules/platform-service"

  service_name = each.key
  namespace    = kubernetes_namespace.platform.metadata[0].name
  environment  = local.env
  image        = each.value.image
  replicas     = local.env == "prod" ? each.value.prod_replicas : each.value.dev_replicas
  env_vars     = each.value.env_vars
}
