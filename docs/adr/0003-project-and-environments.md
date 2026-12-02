# ADR-0003: GCP project and environment model
- Status: Accepted
- Date: 2026-12-02
## Context
Budget allows one project; environments still need isolation.
## Decision
One project decproject-uk-1201 (number 677876101465). Environments are isolated by Terraform root,
state prefix, VPC, CIDRs, identities and name prefix: dec-dev- (Phase 2), dec-qa-, dec-uat-, dec-prd- (Phase 5).
State bucket decproject-uk-1201-tfstate with prefixes bootstrap/ and environments/<env>/.
## Alternatives considered
Project per environment (enterprise target; rejected now for cost and quota).
## Consequences
IAM is project-wide, so identities are scoped by roles and resource-level bindings; a later move to
separate projects is possible because environments are already separate roots.
