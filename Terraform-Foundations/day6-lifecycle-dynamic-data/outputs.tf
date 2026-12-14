output "cluster_system_uid" {
  description = "UID fetched via read-only data source from kube-system"
  value       = data.kubernetes_namespace.kube_system.metadata[0].uid
}
