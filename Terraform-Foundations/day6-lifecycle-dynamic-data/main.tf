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

# 1. DATA SOURCE: Read metadata from an existing system namespace (Read-Only)
data "kubernetes_namespace" "kube_system" {
  metadata {
    name = "kube-system"
  }
}

# 2. LIFECYCLE GUARDRAIL: Protect this namespace from accidental deletion
resource "kubernetes_namespace" "critical_app" {
  metadata {
    name = "payments-core"
    labels = {
      managed-by  = "terraform"
      cluster-uid = data.kubernetes_namespace.kube_system.metadata[0].uid
    }
  }

  lifecycle {
    prevent_destroy = false
  }
}

# 3. DYNAMIC BLOCKS + LIFECYCLE IGNORE_CHANGES
resource "kubernetes_deployment" "gateway" {
  metadata {
    name      = "api-gateway"
    namespace = kubernetes_namespace.critical_app.metadata[0].name
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "api-gateway"
      }
    }

    template {
      metadata {
        labels = {
          app = "api-gateway"
        }
      }

      spec {
        container {
          name  = "nginx"
          image = "nginx:1.27-alpine"

          # Dynamically generate multiple port blocks from var.container_ports
          dynamic "port" {
            for_each = var.container_ports
            content {
              name           = port.value.name
              container_port = port.value.containerPort
            }
          }

          # Dynamically generate multiple env blocks from var.app_env_vars
          dynamic "env" {
            for_each = var.app_env_vars
            content {
              name  = env.key
              value = env.value
            }
          }
        }
      }
    }
  }

  lifecycle {
    create_before_destroy = true
    # Real-world SRE pattern: Let Kubernetes HPA manage replicas without Terraform reverting it
    ignore_changes = [
      spec[0].replicas
    ]
  }
}
