output "cluster_name" {
  description = "Kubernetes cluster name"
  value       = module.k8s_cluster.cluster_name
}

# output "cluster_external_endpoint" {
#   description = "Kubernetes cluster external endpoint"
#   value       = module.k8s_cluster.cluster_external_endpoint
# }

# output "cluster_internal_endpoint" {
#   description = "Kubernetes cluster internal endpoint"
#   value       = module.k8s_cluster.cluster_internal_endpoint
# }

# output "cluster_dns_name" {
#   description = "Kubernetes cluster DNS name"
#   value       = module.k8s_cluster.cluster_dns_name
# }

# output "service_account_name" {
#   description = "Service account name used for cluster"
#   value       = module.k8s_cluster.service_account_name
# }