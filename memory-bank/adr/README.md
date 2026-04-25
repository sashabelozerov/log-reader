---
title: Architecture Decision Records Index
doc_kind: adr
doc_function: index
purpose: Navigation for project ADRs. Read this to find already accepted decisions or create a new ADR from the template.
derived_from:
  - ../dna/governance.md
  - ../flows/templates/adr/ADR-XXX.md
status: active
audience: humans_and_agents
---

# Architecture Decision Records Index

The `memory-bank/adr/` directory stores instantiated project ADRs.

- Create new ADRs from the template [`../flows/templates/adr/ADR-XXX.md`](../flows/templates/adr/ADR-XXX.md).
- Keep only real decision records in this directory, not notes or draft research.
- If there are no ADRs yet, this index remains empty and serves as the expected location for future decisions.

## Naming

- File format: `ADR-XXX-short-decision-name.md`
- Numbering is monotonic and is not reused
- The file title must match `title` in frontmatter

## Statuses

- `proposed` — the decision has been formulated but not yet accepted
- `accepted` — the decision is accepted and considered canonical input for downstream documents
- `superseded` — the decision has been replaced by another ADR
- `rejected` — the decision was considered and rejected
