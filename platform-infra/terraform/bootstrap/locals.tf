locals {
  labels = {
    project     = "decproject"
    environment = "shared"
    managed_by  = "terraform"
    owner       = "utkarsh"
  }
  state_bucket = "${var.project_id}-tfstate"
  pool_name    = google_iam_workload_identity_pool.github.name
}
