terraform {
  backend "gcs" {
    bucket = "decproject-uk-1201-tfstate"
    prefix = "environments/dev"
  }
}
