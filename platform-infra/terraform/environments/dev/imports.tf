# Recovery, Module 1.9 (ticket #20, lesson P-DEC-11): the first DEV apply created this VPC in GCP, but the
# provider failed while polling the operation (API propagation, P-DEC-10), so it never reached the state.
# Adopted declaratively through review - no manual `terraform import`. Remove this block after it is applied.
import {
  to = module.network.module.vpc.google_compute_network.network
  id = "projects/${var.project_id}/global/networks/dec-dev-vpc"
}
