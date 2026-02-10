variable "network_id" {
  type = string
}

# variable "subnet_a_id" {
#   type = string
# }

# variable "subnet_b_id" {
#   type = string
# }

# variable "subnet_a_zone" {
#   type = string
# }

# variable "subnet_b_zone" {
#   type = string
# }

variable "subnet_id" {
  type = list(string)
}

variable "subnet_zone" {
  type = list(string)
}

# variable "subnets_all_id" {
#   type = list(string)
# }

# variable "subnets_all_zone" {
#   type = list(string)
# }