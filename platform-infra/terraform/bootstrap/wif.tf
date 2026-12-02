resource "google_iam_workload_identity_pool" "github" {
  workload_identity_pool_id = "dec-github-pool"
  display_name              = "DecProject GitHub"
  description               = "GitHub Actions OIDC for DecProject repos (ADR-0006)"
  depends_on                = [google_project_service.bootstrap]
}

resource "google_iam_workload_identity_pool_provider" "github" {
  workload_identity_pool_id          = google_iam_workload_identity_pool.github.workload_identity_pool_id
  workload_identity_pool_provider_id = "dec-github-oidc"
  display_name                       = "GitHub OIDC"
  attribute_mapping = {
    "google.subject"                = "assertion.sub"
    "attribute.repository_id"       = "assertion.repository_id"
    "attribute.repository_owner_id" = "assertion.repository_owner_id"
    "attribute.ref"                 = "assertion.ref"
    # repo + environment, e.g. "1480092326:dev" (environment is absent for jobs without one)
    "attribute.repo_env" = "assertion.repository_id + ':' + (has(assertion.environment) ? assertion.environment : 'none')"
    # repo + git ref, e.g. "1480119581:refs/heads/main"
    "attribute.repo_ref" = "assertion.repository_id + ':' + assertion.ref"
  }
  # Only tokens from our GitHub owner AND our three repositories (immutable numeric IDs).
  attribute_condition = "assertion.repository_owner_id == '${var.github_owner_id}' && assertion.repository_id in ['${join("','", values(var.repo_ids))}']"
  oidc {
    issuer_uri = "https://token.actions.githubusercontent.com"
  }
}
