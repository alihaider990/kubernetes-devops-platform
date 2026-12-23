output "deployment_name" {
  description = "Created Kubernetes Deployment name"
  value       = kubernetes_deployment_v1.app.metadata[0].name
}

output "service_name" {
  description = "Created Kubernetes Service name"
  value       = kubernetes_service_v1.app.metadata[0].name
}
