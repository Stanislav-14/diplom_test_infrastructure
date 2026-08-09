variable "node_group_name" {
  type        = string
  description = "Имя группы воркеров k8s"
  default     = "netology-k8s-node-group"
}

variable "platform_id" {
  type        = string
  description = "Тип платформы для нод"
  default     = "standard-v2"
}

variable "node_nat" {
  type        = bool
  description = "Будет ли публичный адрес у нод"
  default     = false
}

variable "resources_nodes" {
  type        = list(number)
  description = "Ресурсы нод ОЗУ и ЦПУ"
  default     = [4, 2]
}

variable "boot_disk_type" {
  type        = string
  description = "Тип диска"
  default     = "network-hdd"
}

variable "boot_disk_size" {
  type        = number
  description = "Объем диска"
  default     = 64
}

variable "scheduling_policy" {
  type        = bool
  description = "Прерываемость нод"
  default     = true
}

variable "container_runtime" {
  type        = string
  description = "Тип контейнерного рантайм"
  default     = "containerd"
}

variable "scale_policy_initial" {
  type        = number
  description = "Начальное кол-во нод"
  default     = 2
}

variable "scale_policy_min" {
  type        = number
  description = "Минимальное кол-во нод"
  default     = 2
}

variable "scale_policy_max" {
  type        = number
  description = "Максимальное кол-во нод"
  default     = 3
}