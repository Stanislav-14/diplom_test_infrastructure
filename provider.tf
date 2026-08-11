terraform {
  required_providers {
    yandex = {
      source = "yandex-cloud/yandex"
      registry_host = "registry.yandexcloud.net"
    }
  }
  required_version = ">= 1.12, < 1.15"

  # подключение удаленного s3 bucket с tfstate
  backend "s3" {
    shared_credentials_files = ["~/.aws/credentials"]
    profile                  = "default"
    bucket                   = "diplom-state-tf"
    key                      = "diplom/terraform.tfstate"
    region                   = "ru-central1"

    use_lockfile = true
    endpoints = {
      s3 = "https://storage.yandexcloud.net"
    }
    skip_region_validation      = true
    skip_credentials_validation = true
    skip_requesting_account_id  = true
    skip_s3_checksum            = true
  }
}

provider "yandex" {
  cloud_id                 = var.cloud_id
  folder_id                = var.folder_id
  service_account_key_file = "/etc/atlantis/yandex/key.json"
  #service_account_key_file = file("~/tokens/terraform/.diplom_key.json")
}

