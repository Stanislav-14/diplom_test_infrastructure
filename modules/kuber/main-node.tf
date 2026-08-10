resource "yandex_kubernetes_node_group" "k8s_node_group_a" {
  cluster_id = yandex_kubernetes_cluster.kuber_cluster.id
  name       = "${var.node_group_name}-${var.subnet_public_a_zone}"
  version    = var.version_cluster_k8s

  instance_template {
    platform_id = var.platform_id
    name        = "node-{instance.zone_id}-{instance.index}"

    network_interface {
      nat        = var.node_nat
      subnet_ids = ["${var.subnet_public_a_id}"]
    }

    resources {
      memory = var.resources_nodes[0]
      cores  = var.resources_nodes[1]
    }

    boot_disk {
      type = var.boot_disk_type
      size = var.boot_disk_size
    }

    scheduling_policy {
      preemptible = var.scheduling_policy
    }

    container_runtime {
      type = var.container_runtime
    }
  }

  scale_policy {
    auto_scale {
      initial = var.scale_policy_initial
      min     = var.scale_policy_min
      max     = var.scale_policy_max
    }
  }

  allocation_policy {
    location {
      zone = var.subnet_public_a_zone
    }
  }

  workload_identity_federation {
    enabled = true
  }
}

resource "yandex_kubernetes_node_group" "k8s_node_group_b" {
  cluster_id = yandex_kubernetes_cluster.kuber_cluster.id
  name       = "${var.node_group_name}-${var.subnet_public_b_zone}"
  version    = var.version_cluster_k8s

  instance_template {
    platform_id = var.platform_id
    name        = "node-{instance.zone_id}-{instance.index}"

    network_interface {
      nat        = var.node_nat
      subnet_ids = ["${var.subnet_public_b_id}"]
    }

    resources {
      memory = var.resources_nodes[0]
      cores  = var.resources_nodes[1]
    }

    boot_disk {
      type = var.boot_disk_type
      size = var.boot_disk_size
    }

    scheduling_policy {
      preemptible = var.scheduling_policy
    }

    container_runtime {
      type = var.container_runtime
    }
  }

  scale_policy {
    auto_scale {
      initial = var.scale_policy_initial
      min     = var.scale_policy_min
      max     = var.scale_policy_max
    }
  }

  allocation_policy {
    location {
      zone = var.subnet_public_b_zone
    }
  }

  workload_identity_federation {
    enabled = true
  }
}

resource "yandex_kubernetes_node_group" "k8s_node_group_d" {
  cluster_id = yandex_kubernetes_cluster.kuber_cluster.id
  name       = "${var.node_group_name}-${var.subnet_public_d_zone}"
  version    = var.version_cluster_k8s

  instance_template {
    platform_id = var.platform_id
    name        = "node-{instance.zone_id}-{instance.index}"

    network_interface {
      nat        = var.node_nat
      subnet_ids = ["${var.subnet_public_d_id}"]
    }

    resources {
      memory = var.resources_nodes[0]
      cores  = var.resources_nodes[1]
    }

    boot_disk {
      type = var.boot_disk_type
      size = var.boot_disk_size
    }

    scheduling_policy {
      preemptible = var.scheduling_policy
    }

    container_runtime {
      type = var.container_runtime
    }
  }

  scale_policy {
    auto_scale {
      initial = var.scale_policy_initial
      min     = var.scale_policy_min
      max     = var.scale_policy_max
    }
  }

  allocation_policy {
    location {
      zone = var.subnet_public_d_zone
    }
  }

  workload_identity_federation {
    enabled = true
  }
}