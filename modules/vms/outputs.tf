output "out" {
  value = concat(module.marketing-vm.fqdn, module.analytics-vm.fqdn)
}

output "all" {
  value = concat([module.marketing-vm], [module.analytics-vm])
}