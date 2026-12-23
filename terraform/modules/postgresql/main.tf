resource "kubernetes_deployment_v1" "postgres" {


  metadata {
    name = var.deployment_name

  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "postgres"
      }
    }

    template {
      metadata {
        labels = {
          app = "postgres"
        }

        annotations = {
          "kubectl.kubernetes.io/restartedAt" = "2026-12-18T11:48:17Z"
        }
      }

      spec {
        automount_service_account_token = false
        enable_service_links            = false
        container {
          name  = "postgres"
          image = var.image

          port {
            container_port = 5432
          }

          env {
            name  = "POSTGRES_DB"
            value = var.database_name
          }

          env {
            name  = "POSTGRES_USER"
            value = var.database_user
          }

          env {
            name = "POSTGRES_PASSWORD"

            value_from {
              secret_key_ref {
                name = var.secret_name
                key  = "POSTGRES_PASSWORD"
              }
            }
          }

          volume_mount {
            name       = "postgres-storage"
            mount_path = "/var/lib/postgresql/data"
          }
        }

        volume {
          name = "postgres-storage"

          persistent_volume_claim {
            claim_name = var.pvc_name
          }
        }
      }
    }
  }
}

resource "kubernetes_service_v1" "postgres" {

  wait_for_load_balancer = true
  metadata {
    name = var.service_name
  }

  spec {
    selector = {
      app = "postgres"
    }

    port {
      port        = 5432
      target_port = 5432
      protocol    = "TCP"
      node_port   = 30432
    }

    type = "NodePort"
  }
}
resource "kubernetes_persistent_volume_v1" "postgres" {
  metadata {
    name = var.pv_name
  }

  spec {
    capacity = {
      storage = "5Gi"
    }

    access_modes                     = ["ReadWriteOnce"]
    persistent_volume_reclaim_policy = "Retain"
    storage_class_name               = ""
    volume_mode                      = "Filesystem"

    claim_ref {
      name      = var.pvc_name
      namespace = "default"
    }

    persistent_volume_source {
      host_path {
        path = "/opt/k8s/postgres-data"
        type = "Directory"
      }
    }
  }
}
resource "kubernetes_persistent_volume_claim_v1" "postgres" {
  metadata {
    name = var.pvc_name
  }

  spec {
    access_modes       = ["ReadWriteOnce"]
    storage_class_name = ""
    volume_name        = var.pv_name
    volume_mode        = "Filesystem"

    resources {
      requests = {
        storage = "5Gi"
      }
    }
  }
}
