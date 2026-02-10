variable "database_name" {
  type = string
  default = "test"
}

variable "user_name" {
  type = string
  default = "app"
}

variable "db_name" {
  type = string
  default = "example"
}

variable "HA" {
  type = bool
  default = true
}

variable "hosts_HA" {
  type = list(number)
  default = [ 1, 2 ]
}

variable "user_password" {
  type = string
}

