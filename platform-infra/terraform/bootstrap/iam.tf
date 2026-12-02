locals {
  plan_roles = ["roles/viewer", "roles/iam.securityReviewer"]
  deployer_roles = [
    "roles/serviceusage.serviceUsageAdmin", "roles/compute.networkAdmin", "roles/compute.securityAdmin",
    "roles/container.clusterAdmin", "roles/iam.serviceAccountAdmin", "roles/artifactregistry.admin",
    "roles/secretmanager.admin", "roles/monitoring.alertPolicyEditor",
    "roles/monitoring.notificationChannelEditor", "roles/monitoring.dashboardEditor",
  ]
  # The only project roles the deployer may grant (to GKE node / workload SAs).
  grantable_roles = [
    "roles/container.defaultNodeServiceAccount", "roles/logging.logWriter",
    "roles/monitoring.metricWriter", "roles/monitoring.viewer", "roles/stackdriver.resourceMetadata.writer",
  ]
  wif_member = {
    plan     = "principalSet://iam.googleapis.com/${local.pool_name}/attribute.repository_id/${var.repo_ids.platform}"
    deployer = "principalSet://iam.googleapis.com/${local.pool_name}/attribute.repo_env/${var.repo_ids.platform}:dev"
    addons   = "principalSet://iam.googleapis.com/${local.pool_name}/attribute.repo_env/${var.repo_ids.platform}:dev"
    pusher   = "principalSet://iam.googleapis.com/${local.pool_name}/attribute.repo_ref/${var.repo_ids.boutique}:refs/heads/main"
  }
}
resource "google_service_account_iam_member" "wif" {
  for_each           = local.wif_member
  service_account_id = google_service_account.sa[each.key].name
  role               = "roles/iam.workloadIdentityUser"
  member             = each.value
}
resource "google_project_iam_member" "plan" {
  for_each = toset(local.plan_roles)
  project  = var.project_id
  role     = each.value
  member   = google_service_account.sa["plan"].member
}
resource "google_project_iam_member" "deployer" {
  for_each = toset(local.deployer_roles)
  project  = var.project_id
  role     = each.value
  member   = google_service_account.sa["deployer"].member
}
resource "google_project_iam_member" "deployer_limited_iam_admin" {
  project = var.project_id
  role    = "roles/resourcemanager.projectIamAdmin"
  member  = google_service_account.sa["deployer"].member
  condition {
    title       = "only-node-roles"
    description = "Deployer may grant only GKE node/workload roles (ADR-0006)"
    expression  = "api.getAttribute('iam.googleapis.com/modifiedGrantsByRole', []).hasOnly(['${join("','", local.grantable_roles)}'])"
  }
}
resource "google_project_iam_member" "addons" {
  project = var.project_id
  role    = "roles/container.admin"
  member  = google_service_account.sa["addons"].member
}
resource "google_storage_bucket_iam_member" "state_read" {
  bucket = google_storage_bucket.tfstate.name
  role   = "roles/storage.objectViewer"
  member = google_service_account.sa["plan"].member
}
resource "google_storage_bucket_iam_member" "state_write" {
  bucket = google_storage_bucket.tfstate.name
  role   = "roles/storage.objectAdmin"
  member = google_service_account.sa["deployer"].member
}
