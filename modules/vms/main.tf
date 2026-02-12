module "marketing-vm" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=v1.0.0"
  env_name       = var.vm_marketing[0]
  network_id     = var.network_id
  subnet_zones = [var.subnet_zone[0], var.subnet_zone[1]]
  subnet_ids = [var.subnet_id[0], var.subnet_id[1]]
  # subnet_zones   = [var.subnet_a_zone, var.subnet_b_zone]
  # subnet_ids     = [var.subnet_a_id, var.subnet_b_id]
  instance_name  = var.vm_marketing[1]
  instance_count = 1
  image_family   = var.vm_family_image
  public_ip      = true

  labels = {
    owner   = var.vm_marketing[2],
    project = var.vm_marketing[0]
  }

  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yml", {
      public_key = var.public_key,
      username   = var.username,
      packages   = join("\n", [
        for p in var.packages : "  - ${p}"]),
    })
    serial-port-enable = 1
  }

}

module "analytics-vm" {
  source         = "git::https://github.com/udjin10/yandex_compute_instance.git?ref=v1.0.0"
  env_name       = var.vm_analystics[0]
  network_id     = var.network_id
  subnet_zones = [ var.subnet_zone[0] ]
  subnet_ids = [ var.subnet_id[0] ]
  # subnet_zones   = [var.subnet_a_zone]
  # subnet_ids     = [var.subnet_a_id]
  instance_name  = var.vm_analystics[1]
  instance_count = 1
  image_family   = var.vm_family_image
  public_ip      = true

  labels = {
    owner   = var.vm_analystics[2],
    project = var.vm_analystics[0]
  }

  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yml", {
      public_key = var.public_key,
      username   = var.username,
      packages   = join("\n", [
        for p in var.packages : "  - ${p}"]),
    })
    serial-port-enable = 1
  }

}
