variable "public_key" {
  type    = string
  # default = "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIK1G6kPji/zHzIQX2MzVRShxW/YKO+rNjIb/rKasrvoX stas@terraform"
}

variable "packages" {
  type    = list(string)
  default = ["nginx"]
}

variable "username" {
  type    = string
  default = "stas"
}

variable "vm_marketing" {
  type    = list(string)
  default = ["marketing", "marketing-vm", "marketing_people"]
}

variable "vm_analystics" {
  type    = list(string)
  default = ["analytics", "analytcs-vm", "analytics_people"]
}

variable "vm_family_image" {
  type        = string
  default     = "ubuntu-2404-lts-oslogin"
  description = "VM image family"
}

