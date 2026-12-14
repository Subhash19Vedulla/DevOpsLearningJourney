output "service_dns_name" {
  description = "Internal Kubernetes DNS name for this microservice"
  value       = "${kubernetes_service.this.metadata[0].name}.${var.namespace}.svc.cluster.local"
}

output "deployment_name" {
  description = "Created deployment name"
  value       = kubernetes_deployment.this.metadata[0].name
}
