---
title: Architecture Patterns
doc_kind: domain
doc_function: canonical
purpose: Canonical place for project architecture boundaries. Read when changes affect modules, background processes, integrations, or configuration.
derived_from:
  - ../dna/governance.md
status: active
audience: humans_and_agents
---

# Architecture Patterns

## Rules

- No heavy log platforms like OpenSearch, Loki, ClickHouse
- No complex ingestion pipelines
- Optimize for simplicity and low cost over performance
- System should work in on-demand / session-based mode (no always-on infrastructure required)

