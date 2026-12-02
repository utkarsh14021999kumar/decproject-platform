# ADR-0005: Network and CIDR plan
- Status: Accepted
- Date: 2026-12-02
## Decision
| Env | Subnet | Pods | Services |
|---|---|---|---|
| dev | 10.10.1.0/24 | 10.20.0.0/16 | 10.30.0.0/20 |
| qa  | 10.13.1.0/24 | 10.23.0.0/16 | 10.33.0.0/20 |
| uat | 10.11.1.0/24 | 10.21.0.0/16 | 10.31.0.0/20 |
| prd | 10.12.1.0/24 | 10.22.0.0/16 | 10.32.0.0/20 |
Custom-mode VPC per environment, Private Google Access on, Cloud NAT for egress, default VPC removed.
Firewall: deny all ingress; allow Google health checks 130.211.0.0/22 and 35.191.0.0/16; IAP SSH 35.235.240.0/20.
## Consequences
Ranges never overlap, so VPN/peering between environments stays possible later.
