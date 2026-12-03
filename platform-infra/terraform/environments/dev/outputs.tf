output "cluster_name" {
  value = module.gke.name
}
output "cluster_location" {
  value = module.gke.location
}
output "network_name" {
  value = module.network.network_name
}
output "subnet_name" {
  value = local.subnet
}
output "registry_repository" {
  value = "${var.region}-docker.pkg.dev/${var.project_id}/${local.name}-docker"
}
output "service_accounts" {
  value = { gke_node = local.node_email, app_runtime = google_service_account.app_runtime.email }
}
