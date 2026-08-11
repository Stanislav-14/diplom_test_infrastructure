variable "cloud_id" {
  type        = string
  description = "ID владельца облака"
  default = "b1gpt9ji7bna835e57op"
}
variable "folder_id" {
  type        = string
  description = "ID владельца каталога"
  default = "b1gcueo7ju4uif0skn7d"
}

variable "sa_master_name" {
  type        = string
  description = "Имя сервисного аккаунта для мастеров k8s"
  default     = "k8s-master-sa"
}

variable "sa_worker_name" {
  type        = string
  description = "Имя сервисного аккаунта для мастеров k8s"
  default     = "k8s-worker-sa"
}







