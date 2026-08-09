variable "vpc_name" {
  type        = string
  default     = "develop"
  description = "VPC network&subnet имя"
}

variable "subnet_zones" {
  type        = list(string)
  default     = ["ru-central1-a", "ru-central1-b", "ru-central1-d"]
  description = "Зоны доступности"
}

variable "subnet_names" {
  type        = list(string)
  default     = ["public", "private"]
  description = "Тип подсети"
}

variable "cidr_block_public" {
  type        = list(string)
  default     = ["10.1.0.0/16", "10.2.0.0/16", "10.3.0.0/16"]
  description = "Блок адресов для публичной сети"
}

variable "cidr_block_private" {
  type        = list(string)
  default     = ["192.168.1.0/24", "192.168.2.0/24", "192.168.3.0/24"]
  description = "Блок адресов для приватной сети"
}

