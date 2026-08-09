variable "kuber_name_cluster" {
  type        = string
  description = "Имя k8s кластера"
  default     = "netology-k8s-cluster"
}

variable "version_cluster_k8s" {
  type        = string
  description = "Версия кластера k8s"
  default     = "1.34"
}

variable "release_channel" {
  type        = string
  description = "Релиз k8s"
  default     = "STABLE"
}

variable "network_policy_provider" {
  type        = string
  description = "CNI плагин"
  default     = "CALICO"
}

variable "node_ipv4_cidr_mask_size" {
  type        = number
  description = "Маска для подсетей нод"
  default     = 24
}

variable "region" {
  type        = string
  description = "Регион кластера k8s"
  default     = "ru-central1"
}

variable "public_ip_k8s" {
  type        = bool
  description = "Будет ли публичный адрес"
  default     = true
}

variable "master_logging" {
  type        = list(bool)
  description = "Булевое значени для логирования кластера"
  default     = [true, false]
}

variable "scale_policy" {
  type        = string
  description = "Тип ресурсов для кластера"
  default     = "s-c2-m8"
}