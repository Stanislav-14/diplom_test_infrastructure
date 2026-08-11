variable "gitlab_image_family" {
  type = string
  description = "Семейство ОС для gitlab"
}

variable "gitlab_name" {
  type = string
  description = "Имя gitlab машины"
}

variable "vm_gitlab_platform_id" {
  type        = string
  description = "VM platform id"
}

variable "preemptible" {
  type    = bool
  description = "Прерываемость"
}

variable "cores" {
  type    = number
  description = "Количество ЦПУ"
}

variable "memory" {
  type    = number
  description = "Количество памяти"
}

variable "core_fraction" {
  type    = number
  description = "Доля использования ЦПУ"
}

variable "type_disk" {
  type    = string
  description = "Тип диска"
}

variable "size_disk" {
  type    = number
  description = "Размер диска"
}

variable "nat_public_ip" {
  type    = bool
  description = "Будет ли публичный адрес"
}

variable "username" {
  type        = string
  description = "Имя пользователя"
}

variable "public_key" {
  type = string
  description = "Публичный ключ SSH"
}

