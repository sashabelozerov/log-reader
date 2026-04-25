---
title: Use Cases Index
doc_kind: use_case
doc_function: index
purpose: Navigation for instantiated project use cases. Read this to find a canonical product scenario or register a new one.
derived_from:
  - ../dna/governance.md
  - ../flows/templates/use-case/UC-XXX.md
status: active
audience: humans_and_agents
---

# Use Cases Index

The `memory-bank/use-cases/` directory stores canonical user and operational scenarios for the project.

A use case is needed for a scenario that lives at the product level, repeats over time, and can be upstream for multiple feature packages. It does not replace `SC-*` entries inside `feature.md`: `SC-*` describes acceptance scenarios for a delivery unit, while `UC-*` describes durable system behavior at the project level.

## When To Create A Use Case

- a new stable user or operational scenario appears;
- several features implement or change the same flow;
- a canonical owner is needed for trigger, preconditions, main flow, and postconditions.

## When A Use Case Is Not Needed

- the scenario is one-off and lives only inside one feature;
- it is an implementation detail, not a product or operational flow;
- it is sufficient to describe it through `SC-*` in `feature.md`.

## Registry

| UC ID | Title | Status | Primary actor | Upstream PRD | Implemented by | Last updated |
| --- | --- | --- | --- | --- | --- | --- |
| `UC-XXX` | Scenario title | `draft` / `active` / `archived` | Who starts the flow | `PRD-XXX` / `none` | `FT-XXX` | YYYY-MM-DD |

## Naming

- File format: `UC-XXX-short-name.md`
- Instead of `XXX`, use a stable project identifier
- One use case can be upstream for multiple feature packages

## Template

- Use the template [`../flows/templates/use-case/UC-XXX.md`](../flows/templates/use-case/UC-XXX.md)
