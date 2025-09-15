output "cluster_name" {
  description = "Kubernetes cluster name"
  value       = yandex_kubernetes_cluster.k8s-cluster.name
}

# output "kubeconfig" {
#   description = "Kubernetes configuration for cluster access"
#   value       = <<EOT
# apiVersion: v1
# clusters:
# - cluster:
#     certificate-authority-data: ${base64encode(yandex_kubernetes_cluster.k8s.master[0].cluster_ca_certificate)}
#     server: ${yandex_kubernetes_cluster.k8s.master[0].external_v4_endpoint}
#   name: ${yandex_kubernetes_cluster.k8s.name}
# contexts:
# - context:
#     cluster: ${yandex_kubernetes_cluster.k8s.name}
#     user: ${yandex_iam_service_account.k8s-sa.name}
#   name: ${yandex_kubernetes_cluster.k8s.name}
# current-context: ${yandex_kubernetes_cluster.k8s.name}
# kind: Config
# users:
# - name: ${yandex_iam_service_account.k8s-sa.name}
#   user:
#     token: ${base64encode(yandex_iam_service_account_key.k8s-sa-key.private_key)}
# EOT
#   sensitive = true
# }