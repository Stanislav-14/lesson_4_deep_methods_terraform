output "vpc_network" {
    value = yandex_vpc_network.develop
}

# output "subnet_a" {
#   value = yandex_vpc_subnet.develop_a
# }

# output "subnet_b" {
#   value = yandex_vpc_subnet.develop_b
# }

output "subnets" {
  value = {
    for zone, subnet in yandex_vpc_subnet.develop :
    zone => {
      id = subnet.id
      zone = subnet.zone
    }
  }
}