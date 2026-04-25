---
title: Configuration Guide
doc_kind: engineering
doc_function: canonical
purpose: Document for the configuration ownership model. Read when describing the project's env contract, naming conventions, and config sources.
derived_from:
  - ../dna/governance.md
status: active
audience: humans_and_agents
---

# Configuration Guide

## Configuration Architecture

### File Layout

```text
config/
├── application.yml
├── environments/
├── secrets/
└── ...
```
