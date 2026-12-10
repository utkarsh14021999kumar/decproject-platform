# ADR-0008: GKE cluster design
- Status: Accepted
- Date: 2026-12-02
## Decision
Cluster dec-dev-gke: Standard, zonal asia-south1-a, private nodes, DNS-based control-plane endpoint (no public IP
endpoint), Workload Identity, Gateway API standard channel, network policy, shielded nodes, deletion protection,
regular release channel with a maintenance window.
Node pools from day one:
- dec-dev-system-pool: e2-medium, standard VMs, autoscaling 1-2 (Argo CD, kube-system).
- dec-dev-app-pool: e2-standard-2, Spot, autoscaling 1-2, taint so only application pods schedule there.
lifecycle ignore_changes = [initial_node_count] so pause/resume never replaces pools.
## Consequences
About 8 vCPUs when running; quota is checked in Phase 2 pre-flight.
## Amendment 1 (2026-12-03, #13) - implementation details
- Network policy is enforced by GKE Dataplane V2 (datapath ADVANCED_DATAPATH) instead of Calico.
- Control plane: private endpoint + IAM-controlled DNS endpoint (external traffic allowed, IAM-gated),
  no authorized CIDRs; control-plane range 172.16.0.0/28; maintenance window daily 20:30 UTC (02:00 IST).
- App pool taint workload=app:NoSchedule; application manifests need the matching toleration (Phase 2).
- Node pool initial_node_count is ignored by the module itself (lifecycle), so pause/resume never replaces pools.

## Amendment 2 (2026-12-10, Module 1.9, ticket #20): DEV power switch

DEV must cost close to nothing when nobody works on it. `dev_paused` in
`environments/dev/power-switch.tf` (changed only through a PR, browser edit allowed) sizes both node pools:
- `true`: 0 nodes per pool. No node VMs, boot disks or per-VM NAT charges. Control plane (one zonal cluster,
  covered by the GKE free tier), VPC, firewall, router/NAT, registry, IAM and state are kept.
- `false`: fixed 1 node per pool (system e2-medium, app Spot e2-standard-2).
DEV pools therefore use a fixed size instead of autoscaling (deterministic cost and verification); autoscaling
remains the design for UAT/PROD. The apply pipeline's Verify job expects 0 node VMs when paused, 2 when running.
