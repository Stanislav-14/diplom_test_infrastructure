variable "vpc_name" {
  type        = string
  description = "VPC network&subnet имя"
}

variable "subnet_zones" {
  type        = list(string)
  description = "Зоны доступности"
}

variable "subnet_names" {
  type        = list(string)
  description = "Тип подсети"
}

variable "cidr_block_public" {
  type        = list(string)
  description = "Блок адресов для публичной сети"
}

variable "cidr_block_private" {
  type        = list(string)
  description = "Блок адресов для приватной сети"
}