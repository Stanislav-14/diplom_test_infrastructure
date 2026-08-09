resource "yandex_kubernetes_cluster" "kuber_cluster" {
  name = var.kuber_name_cluster

  network_id               = var.network_id
  network_policy_provider  = var.network_policy_provider
  node_ipv4_cidr_mask_size = var.node_ipv4_cidr_mask_size
  release_channel          = var.release_channel
  service_account_id       = var.service_account_id
  node_service_account_id  = var.node_service_account_id

  master {
    version   = var.version_cluster_k8s
    public_ip = var.public_ip_k8s

    regional {
      region = var.region
      location {
        zone      = var.subnet_public_a_zone
        subnet_id = var.subnet_public_a_id
      }
      location {
        zone      = var.subnet_public_b_zone
        subnet_id = var.subnet_public_b_id
      }
      location {
        zone      = var.subnet_public_d_zone
        subnet_id = var.subnet_public_d_id
      }
    }

    master_logging {
      enabled                    = var.master_logging[0]
      kube_apiserver_enabled     = var.master_logging[0]
      cluster_autoscaler_enabled = var.master_logging[0]
      events_enabled             = var.master_logging[0]
      audit_enabled              = var.master_logging[0]
    }

    scale_policy {
      auto_scale {
        min_resource_preset_id = var.scale_policy
      }
    }
  }

  workload_identity_federation {
    enabled = true
  }

}