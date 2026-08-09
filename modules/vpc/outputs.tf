output "vpc_network_id" {
  value = yandex_vpc_network.develop.id
}

output "subnet_public_a_id" {
  value = yandex_vpc_subnet.public_a.id
}

output "subnet_public_b_id" {
  value = yandex_vpc_subnet.public_b.id
}

output "subnet_public_d_id" {
  value = yandex_vpc_subnet.public_d.id
}

output "subnet_private_a_id" {
  value = yandex_vpc_subnet.private_a.id
}

output "subnet_private_b_id" {
  value = yandex_vpc_subnet.private_b.id
}

output "subnet_private_d_id" {
  value = yandex_vpc_subnet.private_d.id
}

output "subnet_public_a_zone" {
  value = yandex_vpc_subnet.public_a.zone
}

output "subnet_public_b_zone" {
  value = yandex_vpc_subnet.public_b.zone
}

output "subnet_public_d_zone" {
  value = yandex_vpc_subnet.public_d.zone
}

output "subnet_private_a_zone" {
  value = yandex_vpc_subnet.private_a.zone
}

output "subnet_private_b_zone" {
  value = yandex_vpc_subnet.private_b.zone
}

output "subnet_private_d_zone" {
  value = yandex_vpc_subnet.private_d.zone
}

