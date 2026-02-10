
module "vm" {
  source        = "./modules/vms"
  subnet_id = local.subnet_ids
  subnet_zone = local.subnet_zones
  network_id    = local.vpc_network
  public_key = local.ssh_key
  # subnet_a_id   = local.subnet_a_id
  # subnet_b_id   = local.subnet_b_id
  # subnet_a_zone = local.subnet_a_zone
  # subnet_b_zone = local.subnet_b_zone
}

module "vpc_dev" {
  source       = "./modules/vpc"
  subnets = var.subnets
  # default_zone = var.default_zone
  # default_cidr = var.default_cidr
  env_name     = var.vpc_name
}

module "db_cluster" {
  source = "./modules/db_mysql"
  subnet_id = local.subnet_ids
  subnet_zone = local.subnet_zones
  network_id    = local.vpc_network
  db_name = var.db_name
  HA = var.HA
  hosts_HA = var.hosts_HA
}

module "db_user" {
  source = "./modules/db_user"
  cluster_id = local.cluster_id
  user_name = var.user_name
  database_name = var.database_name
  user_password = var.user_password
}

module "local_s3_bucket" {
  source = "./modules/local_s3_bucket"
}