variable "folder_id" {
  type = string
}

variable "service_account_id" {
  type        = string
  description = "ID сервисного аккаунта для master"
}

variable "node_service_account_id" {
  type        = string
  description = "ID сервисного аккаунта для worker"
}

variable "kuber_name_cluster" {
  type        = string
  description = "Имя k8s кластера"
}

variable "version_cluster_k8s" {
  type        = string
  description = "Версия кластера k8s"
}

variable "release_channel" {
  type        = string
  description = "Релиз k8s"
}

variable "network_policy_provider" {
  type        = string
  description = "CNI плагин"
}

variable "node_ipv4_cidr_mask_size" {
  type        = number
  description = "Маска для подсетей нод"
}

variable "region" {
  type        = string
  description = "Регион кластера k8s"
}

variable "public_ip_k8s" {
  type        = bool
  description = "Будет ли публичный адрес"
}

variable "master_logging" {
  type        = list(bool)
  description = "Булевое значени для логирования кластера"
}

variable "scale_policy" {
  type        = string
  description = "Тип ресурсов для кластера"
}