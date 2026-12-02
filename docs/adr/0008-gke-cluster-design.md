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
