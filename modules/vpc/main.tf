#создаем облачную сеть
resource "yandex_vpc_network" "develop" {
  name = var.env_name
}

resource "yandex_vpc_subnet" "develop" {
  for_each = { for subnet in var.subnets : subnet.zone => subnet}

  name = "subnet-${each.key}"
  zone = each.value.zone
  network_id = yandex_vpc_network.develop.id
  v4_cidr_blocks = [ each.value.cidr ]
}

# #создаем подсеть
# resource "yandex_vpc_subnet" "develop_a" {
#   name           = local.name_a
#   zone           = var.default_zone[0]
#   network_id     = yandex_vpc_network.develop.id
#   v4_cidr_blocks = [var.default_cidr[0]]
# }

# resource "yandex_vpc_subnet" "develop_b" {
#   name           = local.name_b
#   zone           = var.default_zone[1]
#   network_id     = yandex_vpc_network.develop.id
#   v4_cidr_blocks = [var.default_cidr[1]]
# }

