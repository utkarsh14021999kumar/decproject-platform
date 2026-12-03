module "registry" {
  source  = "GoogleCloudPlatform/artifact-registry/google"
  version = "0.9.0"

  project_id    = var.project_id
  location      = var.region
  repository_id = "${local.name}-docker"
  format        = "DOCKER"
  description   = "DecProject DEV images - deployed by digest only (ADR-0009)"
  labels        = { component = "registry" }

  docker_config          = { immutable_tags = true }
  cleanup_policy_dry_run = true # review one cycle before enforcing (Phase 2)
  cleanup_policies = {
    "keep-last-10" = {
      action               = "KEEP"
      most_recent_versions = { keep_count = 10 }
    }
    "delete-untagged-7d" = {
      action    = "DELETE"
      condition = { tag_state = "UNTAGGED", older_than = "604800s" }
    }
    "delete-tagged-90d" = {
      action    = "DELETE"
      condition = { tag_state = "TAGGED", older_than = "7776000s" }
    }
  }

  members = {
    readers = ["serviceAccount:${local.node_email}"]
    writers = ["serviceAccount:${local.boot.service_accounts["pusher"]}"]
  }

  depends_on = [google_project_service.dev, google_service_account.gke_node]
}
