# ADR-0004: Region, zone and cost model
- Status: Accepted
- Date: 2026-12-02
## Context
Personal budget; GKE and load balancers bill hourly.
## Decision
Region asia-south1, zone asia-south1-a. Zonal GKE (management fee covered by the GKE free tier).
App pool on Spot VMs; system pool on standard VMs. DEV is paused (node pools scaled to 0) when idle,
resumed through the apply pipeline. Budgets INR 500/1000/2000 managed by Terraform (bootstrap).
## Alternatives considered
Regional cluster (rejected: cost). Autopilot (rejected: less control for learning node pools).
## Consequences
DEV is not highly available; acceptable for DEV. Pause/resume tooling is required in Phase 2.
