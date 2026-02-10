resource "yandex_mdb_mysql_database" "database" {
    cluster_id = var.cluster_id
    name = var.database_name
}

resource "yandex_mdb_mysql_user" "my_user" {
  cluster_id = var.cluster_id
  name = var.user_name
  password = var.user_password
}