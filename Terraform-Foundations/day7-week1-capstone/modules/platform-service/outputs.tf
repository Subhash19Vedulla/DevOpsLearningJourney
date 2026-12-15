output "internal_dns" {
  description = "Cluster-internal DNS endpoint for the microservice"
  value       = "${kubernetes_service.service.metadata[0].name}.${var.namespace}.svc.cluster.local"
}

output "configmap_name" {
  description = "Associated ConfigMap name"
  value       = kubernetes_config_map.service_cfg.metadata[0].name
}
