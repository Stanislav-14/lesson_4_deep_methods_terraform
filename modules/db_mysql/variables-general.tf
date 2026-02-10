variable "version_db" {
  type = string
  default = "8.0"
}

variable "db_name" {
  type = string
}

variable "host" {
  type = string
  default = "db-host"
}

variable "environment" {
  type = string
  default = "PRESTABLE"
}

variable "resource_preset_id" {
  type = string
  default = "s2.micro"
}

variable "disk_type" {
  type = string
  default = "network-ssd"
}

variable "disk_size" {
  type = number
  default = 20
}

variable "HA" {
  type = bool
}

variable "hosts_HA" {
  type = list(number)
}
