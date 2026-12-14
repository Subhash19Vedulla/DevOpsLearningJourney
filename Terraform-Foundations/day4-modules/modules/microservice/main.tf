locals {
  labels = {
    app         = var.service_name
    environment = var.environment
    managed-by  = "terraform-module"
  }
}

resource "kubernetes_deployment" "this" {
  metadata {
    name      = var.service_name
    namespace = var.namespace
    labels    = local.labels
  }

  spec {
    replicas = var.replicas

    selector {
      match_labels = {
        app = var.service_name
      }
    }

    template {
      metadata {
        labels = local.labels
      }

      spec {
        container {
          name  = var.service_name
          image = var.image

          port {
            container_port = var.container_port
          }
        }
      }
    }
  }
}

resource "kubernetes_service" "this" {
  metadata {
    name      = "${var.service_name}-svc"
    namespace = var.namespace
    labels    = local.labels
  }

  spec {
    selector = {
      app = var.service_name
    }

    port {
      port        = 80
      target_port = var.container_port
    }

    type = "ClusterIP"
  }
}
