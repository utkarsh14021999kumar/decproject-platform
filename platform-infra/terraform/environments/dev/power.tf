# Node pool size from the DEV power switch (power-switch.tf, ADR-0008 Amendment 2):
#   paused  -> both node pools at 0 nodes (no node VMs, disks or per-VM NAT cost)
#   running -> system pool 1 x e2-medium, app pool 1 x Spot e2-standard-2 (fixed size in DEV)
# Kept while paused: control plane (zonal, GKE free tier), VPC, firewall, router/NAT, registry, IAM, state.
locals {
  pool_size = {
    autoscaling = false
    node_count  = local.dev_paused ? 0 : 1
  }
}
