---
title: Stages And Non-Local Environments
doc_kind: engineering
doc_function: canonical
purpose: Document for access to production-like environments. Read when adapting permissions, smoke checks, logs, and runtime operations to the project.
derived_from:
  - ../dna/governance.md
status: active
audience: humans_and_agents
---

# Stages And Non-Local Environments

## Environment Inventory

| Environment | Purpose | Access path | Notes |
| --- | --- | --- | --- |
| `production` | Real users and live traffic | Command, jump host, or UI | Strictest restrictions |
| `staging` | Pre-release verification | Command, URL, or namespace | May be used for smoke |

