---
title: Product Requirements Documents Index
doc_kind: prd
doc_function: index
purpose: Navigation for instantiated project PRDs. Read this to find an existing Product Requirements Document or create a new one from the template.
derived_from:
  - ../dna/governance.md
  - ../flows/templates/prd/PRD-XXX.md
status: active
audience: humans_and_agents
---

# Product Requirements Documents Index

The `memory-bank/prd/` directory stores instantiated project PRDs.

A PRD is needed when the task lives at the product initiative or capability level, not within a single vertical slice. A PRD usually sits between the shared context from [`../domain/problem.md`](../domain/problem.md) and downstream feature packages from [`../features/README.md`](../features/README.md).

## Boundary With `domain/problem.md`

- [`../domain/problem.md`](../domain/problem.md) remains a project-wide document and does not become a PRD.
- A PRD inherits this context through `derived_from`, but records only the initiative-specific problem, users, goals, and scope.
- If a document is needed only to repeat the shared project background, stay at the `domain/problem.md` level.

## When To Create A PRD

- the initiative breaks down into several feature packages;
- users, goals, product scope, and success metrics need to be recorded before implementation design;
- there is a risk of mixing product requirements with architecture/design detail.

## When A PRD Is Not Needed

- the task is local and fits completely in one `feature.md`;
- the shared product context is already covered by [`../domain/problem.md`](../domain/problem.md), and the feature does not require a separate product-layer document.

## Naming

- File format: `PRD-XXX-short-name.md`
- Instead of `XXX`, use the identifier accepted by the project: initiative id, epic id, or another stable key
- One PRD can be upstream for multiple feature packages

## Template

- Use the template [`../flows/templates/prd/PRD-XXX.md`](../flows/templates/prd/PRD-XXX.md)
