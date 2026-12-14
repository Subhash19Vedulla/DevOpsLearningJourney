output "namespace_created" {
  description = "The Kubernetes namespace provisioned"
  value       = kubernetes_namespace.app_ns.metadata[0].name
}

output "deployment_summary" {
  description = "Summary of the deployed application"
  value       = "Deployed ${var.app_name} with ${var.replica_count} replica(s) using nginx:${var.image_tag}"
}
