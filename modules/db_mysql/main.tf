resource "yandex_mdb_mysql_cluster" "cluster_db" {

    name = var.db_name
    environment = var.environment
    network_id = var.network_id
    version = var.version_db

    resources {
      resource_preset_id = var.resource_preset_id
      disk_type_id = var.disk_type
      disk_size = var.disk_size
    }

    dynamic "host" {
      for_each = var.HA ? var.hosts_HA : [1]
      content {
      name = "${var.host}-${host.value}"
      subnet_id = var.subnet_id[0]
      zone = var.subnet_zone[0]
      }
    }
}