# Approval gate for every apply: the reviewer must approve; only main may deploy.
resource "github_repository_environment" "dev" {
  repository  = github_repository.platform.name
  environment = "dev"
  reviewers {
    users = [184352890]
  }
  deployment_branch_policy {
    protected_branches     = false
    custom_branch_policies = true
  }
}
resource "github_repository_environment_deployment_policy" "dev_main" {
  repository     = github_repository.platform.name
  environment    = github_repository_environment.dev.environment
  branch_pattern = "main"
}
