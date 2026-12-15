locals {
  common_labels = {
    app         = var.service_name
    environment = var.environment
    managed-by  = "terraform"
  }
}

resource "kubernetes_config_map" "service_cfg" {
  metadata {
    name      = "${var.service_name}-config"
    namespace = var.namespace
    labels    = local.common_labels
  }

  data = merge(
    {
      SERVICE_NAME = var.service_name
      ENVIRONMENT  = var.environment
    },
    var.env_vars
  )
}

resource "kubernetes_deployment" "service" {
  metadata {
    name      = var.service_name
    namespace = var.namespace
    labels    = local.common_labels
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
        labels = local.common_labels
      }

      spec {
        container {
          name  = var.service_name
          image = var.image

          port {
            container_port = var.container_port
          }

          dynamic "env" {
            for_each = kubernetes_config_map.service_cfg.data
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
    ignore_changes = [
      spec[0].replicas
    ]
  }
}

resource "kubernetes_service" "service" {
  metadata {
    name      = "${var.service_name}-svc"
    namespace = var.namespace
    labels    = local.common_labels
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
