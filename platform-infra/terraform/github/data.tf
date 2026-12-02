# Read bootstrap outputs (WIF provider, service accounts, state bucket) - single source of truth.
data "terraform_remote_state" "bootstrap" {
  backend = "gcs"
  config = {
    bucket = "decproject-uk-1201-tfstate"
    prefix = "bootstrap"
  }
}
locals {
  boot = data.terraform_remote_state.bootstrap.outputs
}
