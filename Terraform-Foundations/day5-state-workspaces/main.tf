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
  env = terraform.workspace

  # Automatically scale replicas: 3 for prod, 1 for any other workspace
  replica_map = {
    default = 1
    dev     = 1
    prod    = 3
  }

  replicas = lookup(local.replica_map, local.env, 1)
}

resource "kubernetes_namespace" "env_ns" {
  metadata {
    name = "billing-${local.env}"
    labels = {
      workspace  = local.env
      managed-by = "terraform"
    }
  }
}

resource "kubernetes_deployment" "billing_api" {
  metadata {
    name      = "billing-api"
    namespace = kubernetes_namespace.env_ns.metadata[0].name
  }

  spec {
    replicas = local.replicas

    selector {
      match_labels = {
        app = "billing-api"
      }
    }

    template {
      metadata {
        labels = {
          app = "billing-api"
          env = local.env
        }
      }

      spec {
        container {
          name  = "nginx"
          image = "nginx:1.27-alpine"
        }
      }
    }
  }
}
resource "kubernetes_config_map" "imported_cfg" {
  metadata {
    name      = "legacy-settings"
    namespace = kubernetes_namespace.env_ns.metadata[0].name
  }

  data = {
    MODE = "strict"
  }
}
