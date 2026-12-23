output "deployment_name" {
  value = module.nginx_app.deployment_name
}

output "service_name" {
  value = module.nginx_app.service_name
}
output "postgres_deployment_name" {
  value = module.postgresql.deployment_name
}

output "postgres_service_name" {
  value = module.postgresql.service_name
}

output "postgres_pv_name" {
  value = module.postgresql.pv_name
}

output "postgres_pvc_name" {
  value = module.postgresql.pvc_name
}
