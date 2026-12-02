# ADR-0002: Branching and change flow
- Status: Accepted
- Date: 2026-12-02
## Context
Changes must be reviewed, checked automatically, approved and traceable.
## Decision
Trunk-based development. main is protected (PR-only, required checks, no bypass, squash merge, branches deleted).
Every change: ticket -> branch (feat|fix|docs|ci/<ticket>-<slug>) -> PR (Refs #ticket) -> gates -> merge ->
pipeline apply with one approval on environment dev -> independent verification -> evidence on ticket -> close.
No terraform apply/destroy or resource-changing gcloud from laptops or Cloud Shell; read-only commands only.
## Alternatives considered
GitFlow (rejected: long-lived branches, slow feedback). Direct apply by engineers (rejected: unreviewed, unrecorded).
## Consequences
Solo project: author = approver is an accepted, documented limitation.
