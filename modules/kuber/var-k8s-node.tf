variable "node_group_name" {
  type        = string
  description = "Имя группы воркеров k8s"
}

variable "platform_id" {
  type        = string
  description = "Тип платформы для нод"
}

variable "node_nat" {
  type        = bool
  description = "Будет ли публичный адрес у нод"
}

variable "resources_nodes" {
  type        = list(number)
  description = "Ресурсы нод ОЗУ и ЦПУ"
}

variable "boot_disk_type" {
  type        = string
  description = "Тип диска"
}

variable "boot_disk_size" {
  type        = number
  description = "Объем диска"
}

variable "scheduling_policy" {
  type        = bool
  description = "прерываемость нод"
}

variable "container_runtime" {
  type        = string
  description = "Тип контейнерного рантайм"
}

variable "scale_policy_initial" {
  type        = number
  description = "Начальное кол-во нод"
}

variable "scale_policy_min" {
  type        = number
  description = "Минимальное кол-во нод"
}

variable "scale_policy_max" {
  type        = number
  description = "Максимальное кол-во нод"
}