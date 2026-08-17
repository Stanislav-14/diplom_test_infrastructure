variable "gitlab_image_family" {
  type = string
  description = "Семейство ОС для gitlab"
  default = "ubuntu-2404-lts-oslogin"
}

variable "gitlab_name" {
  type = string
  description = "Имя gitlab машины"
  default = "gitlab"
}

variable "vm_gitlab_platform_id" {
  type        = string
  default     = "standard-v3"
  description = "VM platform id"
}

variable "preemptible" {
  type    = bool
  description = "Прерываемость"
  default = true
}

variable "cores" {
  type    = number
  description = "Количество ЦПУ"
  default = 10
}

variable "memory" {
  type    = number
  description = "Количество памяти"
  default = 10
}

variable "core_fraction" {
  type    = number
  description = "Доля использования ЦПУ"
  default = 100
}

variable "type_disk" {
  type    = string
  description = "Тип диска"
  default = "network-ssd"
}

variable "size_disk" {
  type    = number
  description = "Размер диска"
  default = 60
}

variable "nat_public_ip" {
  type    = bool
  description = "Будет ли публичный адрес"
  default = true
}

variable "username" {
  type        = string
  default     = "stas"
  description = "Имя пользователя"
}


