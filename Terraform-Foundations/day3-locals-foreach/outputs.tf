output "deployed_services" {
  description = "List of all Kubernetes Services created"
  value       = [for svc in kubernetes_service.apps : svc.metadata[0].name]
}

output "replica_summary" {
  description = "Map of each microservice and its active replica count"
  value       = { for name, dep in kubernetes_deployment.apps : name => dep.spec[0].replicas }
}
