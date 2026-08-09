resource "yandex_vpc_network" "develop" {
  name = var.vpc_name
}


resource "yandex_vpc_gateway" "nat_gateway" {
  name = "${var.vpc_name}-gateway"
  shared_egress_gateway {}
}

resource "yandex_vpc_route_table" "rt" {
  name       = "${var.vpc_name}-rt"
  network_id = yandex_vpc_network.develop.id
  static_route {
    destination_prefix = "0.0.0.0/0"
    gateway_id         = yandex_vpc_gateway.nat_gateway.id
  }
}

resource "yandex_vpc_subnet" "public_a" {
  name           = "${var.vpc_name}-${var.subnet_names[0]}-${var.subnet_zones[0]}"
  zone           = var.subnet_zones[0]
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = [var.cidr_block_public[0]]
  route_table_id = yandex_vpc_route_table.rt.id
}

resource "yandex_vpc_subnet" "public_b" {
  name           = "${var.vpc_name}-${var.subnet_names[0]}-${var.subnet_zones[1]}"
  zone           = var.subnet_zones[1]
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = [var.cidr_block_public[1]]
  route_table_id = yandex_vpc_route_table.rt.id
}

resource "yandex_vpc_subnet" "public_d" {
  name           = "${var.vpc_name}-${var.subnet_names[0]}-${var.subnet_zones[2]}"
  zone           = var.subnet_zones[2]
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = [var.cidr_block_public[2]]
  route_table_id = yandex_vpc_route_table.rt.id
}

resource "yandex_vpc_subnet" "private_a" {
  name           = "${var.vpc_name}-${var.subnet_names[1]}-${var.subnet_zones[0]}"
  zone           = var.subnet_zones[0]
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = [var.cidr_block_private[0]]
}

resource "yandex_vpc_subnet" "private_b" {
  name           = "${var.vpc_name}-${var.subnet_names[1]}-${var.subnet_zones[1]}"
  zone           = var.subnet_zones[1]
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = [var.cidr_block_private[1]]
}

resource "yandex_vpc_subnet" "private_d" {
  name           = "${var.vpc_name}-${var.subnet_names[1]}-${var.subnet_zones[2]}"
  zone           = var.subnet_zones[2]
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = [var.cidr_block_private[2]]
}



