resource "kubernetes_deployment" "mariadb" {
  metadata {
    name = "mariadb"

    labels = {
      app = "mariadb"
    }
  }

  spec {
    replicas = 1

    selector {
      match_labels = {
        app = "mariadb"
      }
    }

    template {
      metadata {
        labels = {
          app = "mariadb"
        }
      }

      spec {
        container {
          name  = "mariadb"
          image = "mariadb:latest"   # boleh ganti tag yang lebih spesifik

          port {
            container_port = 3306
          }

          # user aplikasi
          env {
            name = "MARIADB_USER"
            value_from {
              secret_key_ref {
                name = "mariadb-secret"
                key  = "username"
              }
            }
          }

          # password user
          env {
            name = "MARIADB_PASSWORD"
            value_from {
              secret_key_ref {
                name = "mariadb-secret"
                key  = "password"
              }
            }
          }

          # root password
          env {
            name = "MARIADB_ROOT_PASSWORD"
            value_from {
              secret_key_ref {
                name = "mariadb-secret"
                key  = "password"
              }
            }
          }

          volume_mount {
            name       = "mariadb-storage"
            mount_path = "/var/lib/mysql"
          }
        }

        volume {
          name = "mariadb-storage"

          persistent_volume_claim {
            claim_name = "mariadb-pvc"
          }
        }
      }
    }
  }
}

# Service untuk meng-expose MariaDB
resource "kubernetes_service" "mariadb_service" {
  metadata {
    name = "mariadb-service"
  }

  spec {
    selector = {
      app = "mariadb"
    }

    port {
      port        = 3306   # port di service
      target_port = 3306   # port di container
    }

    type = "NodePort"      # biar enak diakses via minikube service
  }
}
