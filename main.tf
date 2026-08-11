module "VPC" {
  source = "./modules/vpc"
  subnet_names       = var.subnet_names
  subnet_zones       = var.subnet_zones
  vpc_name           = var.vpc_name
  cidr_block_private = var.cidr_block_private
  cidr_block_public  = var.cidr_block_public
}

module "k8s_cluster" {
  source = "./modules/kuber"
  # service_account_id       = module.sa_kuber.master_sa_id
  # node_service_account_id  = module.sa_kuber.worker_sa_id
  service_account_id = data.yandex_iam_service_account.k8s_master_sa.id
  node_service_account_id = data.yandex_iam_service_account.k8s_worker_sa.id
  kuber_name_cluster       = var.kuber_name_cluster
  version_cluster_k8s      = var.version_cluster_k8s
  release_channel          = var.release_channel
  network_policy_provider  = var.network_policy_provider
  node_ipv4_cidr_mask_size = var.node_ipv4_cidr_mask_size
  region                   = var.region
  public_ip_k8s            = var.public_ip_k8s
  master_logging           = var.master_logging
  scale_policy             = var.scale_policy
  node_group_name          = var.node_group_name
  platform_id              = var.platform_id
  node_nat                 = var.node_nat
  resources_nodes          = var.resources_nodes
  boot_disk_type           = var.boot_disk_type
  boot_disk_size           = var.boot_disk_size
  scheduling_policy        = var.scheduling_policy
  container_runtime        = var.container_runtime
  scale_policy_initial     = var.scale_policy_initial
  scale_policy_min         = var.scale_policy_min
  scale_policy_max         = var.scale_policy_max
  network_id               = module.VPC.vpc_network_id
  subnet_private_a_id      = module.VPC.subnet_private_a_id
  subnet_private_b_id      = module.VPC.subnet_private_b_id
  subnet_private_d_id      = module.VPC.subnet_private_d_id
  subnet_public_a_id       = module.VPC.subnet_public_a_id
  subnet_public_b_id       = module.VPC.subnet_public_b_id
  subnet_public_d_id       = module.VPC.subnet_public_d_id
  subnet_private_a_zone    = module.VPC.subnet_private_a_zone
  subnet_private_b_zone    = module.VPC.subnet_private_b_zone
  subnet_private_d_zone    = module.VPC.subnet_private_d_zone
  subnet_public_a_zone     = module.VPC.subnet_public_a_zone
  subnet_public_b_zone     = module.VPC.subnet_public_b_zone
  subnet_public_d_zone     = module.VPC.subnet_public_d_zone
  folder_id                = var.folder_id
}


module "cr" {
  source = "./modules/container_registry"
  cr_name             = var.cr_name
  cr_repo_diplom_name = var.cr_repo_diplom_name
}

data "yandex_iam_service_account" "k8s_master_sa" {
  folder_id = var.folder_id
  name = var.sa_master_name
}

data "yandex_iam_service_account" "k8s_worker_sa" {
  folder_id = var.folder_id
  name = var.sa_worker_name
}


module "gitlab" {
  source = "./modules/gitlab"
  gitlab_image_family = var.gitlab_image_family
  gitlab_name = var.gitlab_name
  vm_gitlab_platform_id = var.vm_gitlab_platform_id
  preemptible = var.preemptible
  cores = var.cores
  core_fraction = var.core_fraction
  memory = var.memory
  type_disk = var.type_disk
  size_disk = var.size_disk
  nat_public_ip = var.nat_public_ip
  username = var.username
  public_key = local.ssh_key
  subnet_public_a_id       = module.VPC.subnet_public_a_id
  subnet_public_a_zone     = module.VPC.subnet_public_a_zone
}