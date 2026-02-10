variable "cloud_id" {
  type    = string
  default = "b1gpt9ji7bna835e57op"
}
variable "folder_id" {
  type    = string
  default = "b1gcueo7ju4uif0skn7d"
}

variable "subnets" {
  type    = list(object({
    zone = string,
    cidr = string
  }))
  default = [ 
    {zone = "ru-central1-a", cidr = "10.0.1.0/24"},
    {zone = "ru-central1-b", cidr = "10.0.2.0/24"},
    {zone = "ru-central1-d", cidr = "10.0.3.0/24"} ]
}

# variable "default_cidr" {
#   type    = list(string)
#   default = ["10.0.1.0/24", "10.0.2.0/24"]
# }
# variable "default_zone" {
#   type    = list(string)
#   default = ["ru-central1-a", "ru-central1-b", "ru-central1-d"]
# }

variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet name"
}

variable "vm_web_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "VM platform id"
}

variable "vm_web_family_image" {
  type        = string
  default     = "ubuntu-2404-lts-oslogin"
  description = "VM image family"
}


