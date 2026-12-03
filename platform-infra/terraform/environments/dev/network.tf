module "network" {
  source  = "terraform-google-modules/network/google"
  version = "18.3.1"

  project_id   = var.project_id
  network_name = "${local.name}-vpc"
  routing_mode = "REGIONAL"

  subnets = [{
    subnet_name               = local.subnet
    subnet_ip                 = var.subnet_cidr
    subnet_region             = var.region
    subnet_private_access     = "true"
    subnet_flow_logs          = "true"
    subnet_flow_logs_interval = "INTERVAL_10_MIN"
    subnet_flow_logs_sampling = "0.1"
  }]

  secondary_ranges = {
    (local.subnet) = [
      { range_name = local.pods_range, ip_cidr_range = var.pods_cidr },
      { range_name = local.services_range, ip_cidr_range = var.services_cidr },
    ]
  }

  ingress_rules = [
    {
      name          = "${local.name}-deny-all-ingress"
      description   = "Default deny (ADR-0005)"
      priority      = 65534
      source_ranges = ["0.0.0.0/0"]
      deny          = [{ protocol = "all" }]
    },
    {
      name                    = "${local.name}-allow-health-checks"
      description             = "Google load balancer health checks to nodes"
      priority                = 1000
      source_ranges           = ["130.211.0.0/22", "35.191.0.0/16"]
      target_service_accounts = [local.node_email]
      allow                   = [{ protocol = "tcp" }]
    },
    {
      name                    = "${local.name}-allow-iap-ssh"
      description             = "SSH only through Identity-Aware Proxy"
      priority                = 1000
      source_ranges           = ["35.235.240.0/20"]
      target_service_accounts = [local.node_email]
      allow                   = [{ protocol = "tcp", ports = ["22"] }]
    },
  ]

  depends_on = [google_project_service.dev]
}

module "cloud_router" {
  source  = "terraform-google-modules/cloud-router/google"
  version = "9.1.0"

  name       = "${local.name}-router"
  project_id = var.project_id
  region     = var.region
  network    = module.network.network_name

  nats = [{
    name                               = "${local.name}-nat"
    source_subnetwork_ip_ranges_to_nat = "ALL_SUBNETWORKS_ALL_IP_RANGES"
    log_config                         = { enable = true, filter = "ERRORS_ONLY" }
  }]
}
