resource "google_service_account" "gke_node" {
  account_id   = local.node_sa
  display_name = "DecProject DEV GKE nodes"
  depends_on   = [google_project_service.dev]
}

resource "google_service_account" "app_runtime" {
  account_id   = local.app_sa
  display_name = "DecProject DEV application runtime (Workload Identity)"
  depends_on   = [google_project_service.dev]
}

# Minimum node role; one of the 5 roles the deployer may grant (bootstrap condition only-node-roles).
resource "google_project_iam_member" "node_default" {
  project    = var.project_id
  role       = "roles/container.defaultNodeServiceAccount"
  member     = "serviceAccount:${local.node_email}"
  depends_on = [google_service_account.gke_node]
}

# The deployer must be able to act as the node SA to create node pools.
resource "google_service_account_iam_member" "deployer_actas_node" {
  service_account_id = google_service_account.gke_node.name
  role               = "roles/iam.serviceAccountUser"
  member             = "serviceAccount:${local.boot.service_accounts["deployer"]}"
}

# Pods using KSA dec-dev/app-runtime act as this SA (pool exists only after the cluster).
resource "google_service_account_iam_member" "app_runtime_wi" {
  service_account_id = google_service_account.app_runtime.name
  role               = "roles/iam.workloadIdentityUser"
  member             = "serviceAccount:${var.project_id}.svc.id.goog[dec-dev/app-runtime]"
  depends_on         = [module.gke]
}
