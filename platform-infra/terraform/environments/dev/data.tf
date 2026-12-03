# Bootstrap outputs (deployer / pusher service accounts) - single source of truth.
data "terraform_remote_state" "bootstrap" {
  backend = "gcs"
  config = {
    bucket = "decproject-uk-1201-tfstate"
    prefix = "bootstrap"
  }
}
