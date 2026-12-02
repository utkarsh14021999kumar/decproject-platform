# Versioned, private bucket for ALL Terraform state (bootstrap/ and environments/<env>/ prefixes).
resource "google_storage_bucket" "tfstate" {
  name                        = local.state_bucket
  location                    = "ASIA-SOUTH1"
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"
  force_destroy               = false
  labels                      = local.labels
  versioning {
    enabled = true
  }
  lifecycle_rule {
    condition {
      num_newer_versions = 20
      with_state         = "ARCHIVED"
    }
    action {
      type = "Delete"
    }
  }
  lifecycle {
    prevent_destroy = true
  }
  depends_on = [google_project_service.bootstrap]
}
