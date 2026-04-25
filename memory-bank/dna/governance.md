---
doc_kind: governance
doc_function: canonical
purpose: SSoT implementation and dependency tree rules. Answers which fact is owned by whom.
derived_from:
  - principles.md
status: active
---
# Document Governance

A `Governed document` is a Markdown file in `memory-bank/` with valid YAML frontmatter. The SSoT principle is defined in [principles.md](principles.md). This document describes how it is enforced.

## SSoT Implementation

1. Only `active` documents are authoritative. `draft` does not override `active`.
2. Among documents allowed by status, upstream wins: first `canonical_for`, then the dependency tree.
3. Publication status (`status`) is separate from entity lifecycle status (`delivery_status`, `decision_status`).

## Source Dependency Tree

1. The `derived_from` field lists direct upstream documents. Authority flows upstream → downstream.
2. The root document is `principles.md`; it has no `derived_from`. Every `active` non-root document must define `derived_from`.
3. Cyclic dependencies are forbidden. Upstream changes may require downstream updates.

## Governance-specific Frontmatter Fields

Governance documents (DNA, flows) use additional fields that are not part of the shared schema (`frontmatter.md`):

| Field | Values | Purpose |
|-|-|-|
| `doc_kind` | `governance`, `project` | Document type. Governance means meta-rules; project means domain/ops |
| `doc_function` | `canonical`, `index`, `template` | Role: canonical owner of a fact, navigation index, or template |

These fields are required for governance documents and are not required in domain/ops/engineering documents.
