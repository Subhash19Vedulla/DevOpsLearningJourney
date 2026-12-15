output "active_environment" {
  value = local.env
}

output "service_endpoints" {
  description = "Internal DNS endpoints for all deployed microservices"
  value       = { for name, mod in module.microservices : name => mod.internal_dns }
}
