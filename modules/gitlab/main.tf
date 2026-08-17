data "yandex_compute_image" "gitlab_image" {
  family = var.gitlab_image_family
}

resource "yandex_compute_instance" "gitlab" {
  name = var.gitlab_name
  platform_id = var.vm_gitlab_platform_id
  hostname = var.gitlab_name
  zone = var.subnet_public_a_zone

  scheduling_policy {
    preemptible = var.preemptible
  }

  resources {
    cores         = var.cores
    memory        = var.memory
    core_fraction = var.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.gitlab_image.id
      type     = var.type_disk
      size     = var.size_disk
    }
  }

  network_interface {
    subnet_id          = var.subnet_public_a_id
    nat                = var.nat_public_ip
  }

  metadata = {
    user-data = templatefile("${path.module}/cloud-init.yml", {
      public_key     = var.public_key,
      username       = var.username,
    })
    serial-port-enable = 1
  }
}

resource "local_file" "inventory" {
  filename = "/home/stas/homeworks_metology/diplom_work_devops_itog/ansible/hosts.ini"
  content = <<-XYZ
    [gitlab]
    ${yandex_compute_instance.gitlab.network_interface.0.nat_ip_address}
    XYZ
}