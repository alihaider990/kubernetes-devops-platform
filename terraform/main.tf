module "nginx_app" {
  source = "./modules/nginx"

  deployment_name = "terraform-nginx"
  service_name    = "terraform-nginx-service"

  image          = "nginx:latest"
  replicas       = 2
  container_port = 80
  service_port   = 80
}
module "postgresql" {
  source = "./modules/postgresql"

  deployment_name = "postgres"
  service_name    = "postgres-service"

  image         = "postgres:16"
  database_name = "devopsdb"
  database_user = "devops"

  secret_name = "postgres-secret"
  pvc_name    = "postgres-pvc"
  pv_name     = "postgres-pv"
}
