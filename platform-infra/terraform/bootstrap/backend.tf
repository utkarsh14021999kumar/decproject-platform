# Stage 2: bootstrap state lives in the versioned state bucket (created in stage 1).
terraform {
  backend "gcs" {
    bucket = "decproject-uk-1201-tfstate"
    prefix = "bootstrap"
  }
}
