# variable "default_zone" {
#   type = list(string)
# }

# variable "default_cidr" {
#   type = list(string)
# }

variable "env_name" {
  type    = string
}

variable "subnets" {
  type = list(object({
    zone = string,
    cidr = string
  }))
}