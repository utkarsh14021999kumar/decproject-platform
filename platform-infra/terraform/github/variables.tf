# Non-secret identifiers for workflows (read from bootstrap state).
locals {
  actions_variables = {
    GCP_PROJECT_ID   = "decproject-uk-1201"
    GCP_REGION       = "asia-south1"
    GCP_WIF_PROVIDER = local.boot.wif_provider
    GCP_PLAN_SA      = local.boot.service_accounts["plan"]
    GCP_DEPLOYER_SA  = local.boot.service_accounts["deployer"]
    GCP_ADDONS_SA    = local.boot.service_accounts["addons"]
    TF_STATE_BUCKET  = local.boot.state_bucket
  }
}
resource "github_actions_variable" "platform" {
  for_each      = local.actions_variables
  repository    = github_repository.platform.name
  variable_name = each.key
  value         = each.value
}
