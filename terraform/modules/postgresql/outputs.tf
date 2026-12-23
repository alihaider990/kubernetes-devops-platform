output "deployment_name" {
  value = kubernetes_deployment_v1.postgres.metadata[0].name
}

output "service_name" {
  value = kubernetes_service_v1.postgres.metadata[0].name
}

output "pv_name" {
  value = kubernetes_persistent_volume_v1.postgres.metadata[0].name
}

output "pvc_name" {
  value = kubernetes_persistent_volume_claim_v1.postgres.metadata[0].name
}
