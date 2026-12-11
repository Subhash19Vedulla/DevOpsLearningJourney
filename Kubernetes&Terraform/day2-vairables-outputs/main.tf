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

# 1. Namespace named dynamically using your variable
resource "kubernetes_namespace" "app_ns" {
  metadata {
    name = "app-${var.environment}"

    labels = {
      env        = var.environment
      managed-by = "terraform"
    }
  }
}

# 2. Deployment using variables for name, replicas, and image tag
resource "kubernetes_deployment" "web" {
  metadata {
    name      = var.app_name
    namespace = kubernetes_namespace.app_ns.metadata[0].name
  }

  spec {
    replicas = var.replica_count

    selector {
      match_labels = {
        app = var.app_name
      }
    }

    template {
      metadata {
        labels = {
          app = var.app_name
          env = var.environment
        }
      }

      spec {
        container {
          name  = "nginx"
          image = "nginx:${var.image_tag}"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}
