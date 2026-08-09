variable "cloud_id" {
  type        = string
  description = "ID владельца облака"
}
variable "folder_id" {
  type        = string
  description = "ID владельца каталога"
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







