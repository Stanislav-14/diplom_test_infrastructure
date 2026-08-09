resource "yandex_container_registry" "cr_diplom" {
  name = var.cr_name
}

resource "yandex_container_repository" "cr_repo_diplom" {
  name = "${yandex_container_registry.cr_diplom.id}/${var.cr_repo_diplom_name}"
}