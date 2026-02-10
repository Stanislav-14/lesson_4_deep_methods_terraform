output "out" {
  value = concat(module.vm.out)
}

output "all" {
  value = concat(module.vm.all)
}

output "vpc_network" {
  value = module.vpc_dev.vpc_network
}

# output "subnet_a" {
#   value = module.vpc_dev.subnet_a
# }

# output "subnet_b" {
#   value = module.vpc_dev.subnet_b
# }

output "subnets" {
  value = module.vpc_dev.subnets
}

# output "bucket_name" {
#   description = "The name of the bucket."
#   value       = module.s3.bucket_name
# }

output "local_vault_example" {
  value = nonsensitive(module.local_s3_bucket)
  sensitive = true
}