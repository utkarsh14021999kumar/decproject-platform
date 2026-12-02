# APIs the bootstrap layer itself needs. Environment roots enable their own APIs.
locals {
  bootstrap_apis = [
    "serviceusage.googleapis.com",
    "cloudresourcemanager.googleapis.com",
    "iam.googleapis.com",
    "iamcredentials.googleapis.com",
    "sts.googleapis.com",
    "storage.googleapis.com",
    "cloudbilling.googleapis.com",
    "billingbudgets.googleapis.com",
  ]
}
resource "google_project_service" "bootstrap" {
  for_each           = toset(local.bootstrap_apis)
  project            = var.project_id
  service            = each.value
  disable_on_destroy = false
}
