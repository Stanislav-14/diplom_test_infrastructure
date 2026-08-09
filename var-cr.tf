variable "cr_name" {
  type        = string
  description = "Имя хранилища образов контейнеров в ЯО"
  default     = "diplom-cr"
}

variable "cr_repo_diplom_name" {
  type        = string
  description = "Имя репозитория в хранилище контейнеров в ЯО"
  default     = "diplom-repository"
}