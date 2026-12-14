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

# Locals: Compute standardized naming and labels once, reuse everywhere
locals {
  namespace_name = "microservices-${var.environment}"

  common_labels = {
    environment = var.environment
    managed-by  = "terraform"
    team        = "platform-engineering"
  }
}

resource "kubernetes_namespace" "platform" {
  metadata {
    name   = local.namespace_name
    labels = local.common_labels
  }
}

# Loop 1: Create a Deployment for EVERY microservice in var.microservices
resource "kubernetes_deployment" "apps" {
  for_each = var.microservices

  metadata {
    name      = each.key
    namespace = kubernetes_namespace.platform.metadata[0].name
    labels    = merge(local.common_labels, { app = each.key })
  }

  spec {
    replicas = each.value.replicas

    selector {
      match_labels = {
        app = each.key
      }
    }

    template {
      metadata {
        labels = merge(local.common_labels, { app = each.key })
      }

      spec {
        container {
          name  = each.key
          image = each.value.image

          port {
            container_port = each.value.port
          }
        }
      }
    }
  }
}

# Loop 2: Create a ClusterIP Service for EVERY microservice
resource "kubernetes_service" "apps" {
  for_each = var.microservices

  metadata {
    name      = "${each.key}-svc"
    namespace = kubernetes_namespace.platform.metadata[0].name
    labels    = local.common_labels
  }

  spec {
    selector = {
      app = each.key
    }

    port {
      port        = 80
      target_port = each.value.port
    }

    type = "ClusterIP"
  }
}
