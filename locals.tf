locals {
  ssh_key = file("~/.ssh/key-for-yandex.pub")
}

locals {
  vpc_network = module.vpc_dev.vpc_network.id
}

# locals {
#   subnet_a_id = module.vpc_dev.subnet_a.id
# }

# locals {
#   subnet_b_id = module.vpc_dev.subnet_b.id
# }

# locals {
#   subnet_a_zone = module.vpc_dev.subnet_a.zone
# }

# locals {
#   subnet_b_zone = module.vpc_dev.subnet_b.zone
# }

locals {
  subnet_ids = [for s in module.vpc_dev.subnets : s.id]
}

locals {
  subnet_zones = [for s in module.vpc_dev.subnets : s.zone ]
}

locals {
  cluster_id = module.db_cluster.cluster_id
}

