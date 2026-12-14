# 1. Terraform Settings Block: Pins the provider source and version
terraform {
  required_version = ">= 1.5.0"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.35"
    }
  }
}

# 2. Provider Block: Authenticates Terraform to your local minikube cluster
provider "kubernetes" {
  config_path    = "~/.kube/config"
  config_context = "minikube"
}

# 3. Resource Block 1: Create a Namespace
resource "kubernetes_namespace" "platform_dev" {
  metadata {
    name = "platform-dev"

    labels = {
      environment = "dev"
      managed-by  = "terraform"
    }
  }
}

# 4. Resource Block 2: Implicit Dependency via Resource Reference
# Notice how metadata.namespace references the namespace resource above.
# Terraform automatically knows it MUST create the namespace BEFORE this quota.
resource "kubernetes_resource_quota" "dev_quota" {
  metadata {
    name      = "dev-compute-quota"
    namespace = kubernetes_namespace.platform_dev.metadata[0].name
  }

  spec {
    hard = {
      "requests.cpu"    = "2"
      "requests.memory" = "2Gi"
      "pods"            = "10"
    }
  }
}

# 5. Resource Block 3: Application Configuration
resource "kubernetes_config_map" "app_settings" {
  metadata {
    name      = "app-config"
    namespace = kubernetes_namespace.platform_dev.metadata[0].name
  }

  data = {
    APP_ENV   = "development"
    LOG_LEVEL = "DEBUG"
  }
}
