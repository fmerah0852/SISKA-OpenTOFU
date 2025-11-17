resource "kubernetes_secret" "mariadb_secret" {
  metadata {
    name = "mariadb-secret"
  }

  data = {
    username = "alfred"       # MARIADB_USER
    password = "siskamariadb"  # MARIADB_PASSWORD & MARIADB_ROOT_PASSWORD
  }
}
