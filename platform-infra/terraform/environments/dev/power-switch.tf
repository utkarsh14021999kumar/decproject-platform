# DEV power switch - change only through a PR (a browser edit is fine). ADR-0008 Amendment 2.
# true = paused (0 nodes, near-zero cost)   false = running (2 nodes)
locals {
  dev_paused = true
}
