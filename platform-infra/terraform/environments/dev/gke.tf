module "gke" {
  source  = "terraform-google-modules/kubernetes-engine/google//modules/private-cluster"
  version = "47.0.0"

  project_id = var.project_id
  name       = "${local.name}-gke"
  regional   = false
  region     = var.region
  zones      = [var.zone]

  network           = module.network.network_name
  subnetwork        = local.subnet
  ip_range_pods     = local.pods_range
  ip_range_services = local.services_range

  # Private control plane; CI uses the IAM-controlled DNS endpoint (ADR-0008).
  enable_private_nodes       = true
  enable_private_endpoint    = true
  master_ipv4_cidr_block     = var.master_cidr
  master_authorized_networks = []
  dns_allow_external_traffic = true

  release_channel        = "REGULAR"
  maintenance_start_time = "20:30"
  gateway_api_channel    = "CHANNEL_STANDARD"
  datapath_provider      = "ADVANCED_DATAPATH" # Dataplane V2 enforces NetworkPolicy
  network_policy         = false
  http_load_balancing    = true
  enable_shielded_nodes  = true
  deletion_protection    = true

  remove_default_node_pool = true
  create_service_account   = false
  service_account          = local.node_email
  grant_registry_access    = false # reader granted on the one repository (registry.tf)
  cluster_resource_labels  = { component = "gke" }

  # Pool size comes from the DEV power switch (power-switch.tf / power.tf, ADR-0008 Amendment 2).
  node_pools = [
    merge({
      name               = "${local.name}-system-pool"
      machine_type       = "e2-medium"
      node_locations     = var.zone
      initial_node_count = 1
      disk_size_gb       = 50
      disk_type          = "pd-balanced"
      image_type         = "COS_CONTAINERD"
      auto_repair        = true
      auto_upgrade       = true
      spot               = false
    }, local.pool_size),
    merge({
      name               = "${local.name}-app-pool"
      machine_type       = "e2-standard-2"
      node_locations     = var.zone
      initial_node_count = 1
      disk_size_gb       = 50
      disk_type          = "pd-balanced"
      image_type         = "COS_CONTAINERD"
      auto_repair        = true
      auto_upgrade       = true
      spot               = true
    }, local.pool_size),
  ]

  node_pools_labels = {
    all                         = {}
    "${local.name}-system-pool" = { workload = "system" }
    "${local.name}-app-pool"    = { workload = "app" }
  }
  node_pools_taints = {
    all                      = []
    "${local.name}-app-pool" = [{ key = "workload", value = "app", effect = "NO_SCHEDULE" }]
  }

  depends_on = [
    google_project_service.dev,
    module.network,
    module.cloud_router,
    google_project_iam_member.node_default,
    google_service_account_iam_member.deployer_actas_node,
  ]
}
