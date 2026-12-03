terraform {
  required_version = "= 1.17.1"
  required_providers {
    google      = { source = "hashicorp/google", version = "= 8.12.0" }
    google-beta = { source = "hashicorp/google-beta", version = "= 8.12.0" }
    kubernetes  = { source = "hashicorp/kubernetes", version = "= 3.5.0" } # required by the GKE module
    random      = { source = "hashicorp/random", version = "= 3.9.1" }     # required by the GKE module
  }
}
