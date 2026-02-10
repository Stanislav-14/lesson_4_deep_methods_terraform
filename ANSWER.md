# Домашнее задание к занятию "`Продвинутые методы работы с Terraform`" - `Кутейкин Станислав`

**ЗДРАВСТВУЙТЕ!**

---

Это конечно круто такой объем работы, но как будто бы перебор, неделя минус на одно задание и то не все сделал ахахах  
И как сейчас описать все, надеюсь не будет сложно посмотреть репозиторий, чтобы не копировать оттуда код сюда

---

## Задание 1

Во-первых, убрал весь хардкор, все в переменных. И получилось в root проекта, вызов локального модуля, который в свою очередь вызывает remote module. Ниже скриншоты одной из серийных консолей, 2 скриншота с двумя ВМ и ouput вывод двух ВМ

![img1.1](./img/img1.1.png)

![img1.2](./img/img1.2.png)

![img1.3](./img/img1.3.png)

![img1.4](./img/img1.4.png)

---

## Задание 2

Тут модуль локально создания сеть и подсетей написан, все что под коментариями это было изначально в этом модуле, потому что потом было задание 4 и переменная типа list(object).

Создание сети и подсетей

```hcl
resource "yandex_vpc_network" "develop" {
  name = var.env_name
}

resource "yandex_vpc_subnet" "develop_a" {
  name           = local.name_a
  zone           = var.default_zone[0]
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = [var.default_cidr[0]]
}

resource "yandex_vpc_subnet" "develop_b" {
  name           = local.name_b
  zone           = var.default_zone[1]
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = [var.default_cidr[1]]
}
```

ouput сетей для их использования в других модулях

```hcl
output "vpc_network" {
    value = yandex_vpc_network.develop
}

output "subnet_a" {
  value = yandex_vpc_subnet.develop_a
}

output "subnet_b" {
  value = yandex_vpc_subnet.develop_b
}
```

Вызов модуля в руте проекта

```hcl
module "vpc_dev" {
  source       = "./modules/vpc"
  subnets = var.subnets
  # default_zone = var.default_zone
  # default_cidr = var.default_cidr
  env_name     = var.vpc_name
}
```

---

## Задание 3

Ниже скриншоты и порядок выполнения всех пунктов задания

![img3.1](./img/img3.1.png)

![img3.2-3](./img/img3.2-3.png)

![img3.4-1](./img/img3.4-1.png)

![img3.4-2](./img/img3.4-2.png)

![img3.5](./img/img3.5.png)

Сгенерированная документация в репозитории под именем README.md

---

## Задание 4

Тут тоже будет много кода, в скриншотах показал, что все получилось

Создание сетей

```hcl
resource "yandex_vpc_subnet" "develop" {
  for_each = { for subnet in var.subnets : subnet.zone => subnet}

  name = "subnet-${each.key}"
  zone = each.value.zone
  network_id = yandex_vpc_network.develop.id
  v4_cidr_blocks = [ each.value.cidr ]
}
```

output сетей

```hcl
output "subnets" {
  value = {
    for zone, subnet in yandex_vpc_subnet.develop :
    zone => {
      id = subnet.id
      zone = subnet.zone
    }
  }
}
```

Переменные сетей

```hcl
variable "subnets" {
  type = list(object({
    zone = string,
    cidr = string
  }))
}
```

В руте проекта передача их модулю ВМ

```hcl
module "vm" {
  source        = "./modules/vms"
  subnet_id = local.subnet_ids
  subnet_zone = local.subnet_zones
  network_id    = local.vpc_network
  public_key = local.ssh_key
}
```

передача в локальные переменные рута

```hcl
locals {
  subnet_ids = [for s in module.vpc_dev.subnets : s.id]
}

locals {
  subnet_zones = [for s in module.vpc_dev.subnets : s.zone ]
}
```

Скриншоты

![img4.1](./img/img4.1.png)

![img4.2](./img/img4.2.png)

![img4.3](./img/img4.3.png)

---

## Задание 5

Кластер при переменной *HA = false* по дефолту создает 1 хост в кластере, при передаче *HA = true* создает 2 хоста, отдельно в рут вынес переменную с кол-вом машин, чтобы еще можно было этим регулировать

Создание кластера БД

```hcl
resource "yandex_mdb_mysql_cluster" "cluster_db" {

    name = var.db_name
    environment = var.environment
    network_id = var.network_id
    version = var.version_db

    resources {
      resource_preset_id = var.resource_preset_id
      disk_type_id = var.disk_type
      disk_size = var.disk_size
    }

    dynamic "host" {
      for_each = var.HA ? var.hosts_HA : [1]
      content {
      name = "${var.host}-${host.value}"
      subnet_id = var.subnet_id[0]
      zone = var.subnet_zone[0]
      }
    }
}
```

Создание базы данных и пользователя

```hcl
resource "yandex_mdb_mysql_database" "database" {
    cluster_id = var.cluster_id
    name = var.database_name
}

resource "yandex_mdb_mysql_user" "my_user" {
  cluster_id = var.cluster_id
  name = var.user_name
  password = var.user_password
}
```

Все в переменных, в принципе всем основным можно из рута управлять. Скриншот плана создания при *HA = false*

![img5.1](./img/img5.1.png)

Скриншот из YC

![img5.2](./img/img5.2.png)

Скриншот при *HA = true*

![img5.3](./img/img5.3.png)

---

## Задание 6

Не делал

---

## Задание 7

Сделал частично, без передачи ключа с помощью terraform. Скриншот вывода output секрета в консоли

![img7.1](./img/img7.1.png)

---

## Задание 8

Не делал

---

Да может быть поленился и не сделал остальные задания со звездочкой, но если честно, подзадолбался столько над одним сидеть, с учетом что модуль в конце февраля заканчивается а впереди еще одно занятие и курсовая. Корю себя за это, но как есть.

**СПАСИБО ЗА ПРОВЕРКУ!**
