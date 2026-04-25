---
title: FT-XXX Feature README Template
doc_kind: feature
doc_function: template
purpose: Governed wrapper template for a feature-level `README.md`. Read this to instantiate the feature's bootstrap-safe routing layer without mixing wrapper metadata with the target README frontmatter.
derived_from:
  - ../../feature-flow.md
  - ../../../dna/frontmatter.md
status: active
audience: humans_and_agents
template_for: feature
template_target_path: ../../../features/FT-XXX/README.md
---

# FT-XXX Feature Template

This file describes the template wrapper itself. The instantiated feature README lives below as an embedded contract and is copied into the feature package without wrapper frontmatter and history.

## Wrapper Notes

The `memory-bank/flows/templates/feature/` directory stores feature package wrapper templates: this README template, canonical feature templates for short and large features, and the derived template for `implementation-plan.md`. When creating a new feature package, the embedded README must remain bootstrap-safe: at first it routes only to the instantiated `feature.md`, and optional `implementation-plan.md` plus related ADRs are added only after the relevant documents exist.

Optional routes for a living feature package are added after the relevant documents appear. Typical examples of post-bootstrap routes:

- [`implementation-plan.md`](implementation-plan.md)
  Read when you need to break implementation down into steps, workstreams, checkpoints, and traceability to canonical IDs after this file appears.
  Answers the question: how to move feature implementation from the current state to acceptance.

- `../../../adr/ADR-XXX.md`
  Read when a related ADR exists for the feature and you need to write or check it with the correct `decision_status`.
  Answers the question: why a specific architecture or engineering decision is chosen for the feature and what stage it is in.

## Instantiated Frontmatter

```yaml
title: "FT-XXX: Feature Package"
doc_kind: feature
doc_function: index
purpose: "Bootstrap-safe navigation for feature documentation. Read this to go to canonical `feature.md` first and add optional derived docs only after they appear."
derived_from:
  - ../../dna/governance.md
  - feature.md
status: active
audience: humans_and_agents
```

## Instantiated Body

```markdown
# FT-XXX: Feature Package

## About This Section

The feature package directory stores canonical `feature.md`; optional derived/external routes are added only after the relevant documents appear. Read `feature.md` first, then expand routing as execution and decision artifacts appear.

## Annotated Index

- [`feature.md`](feature.md)
  Read when you need to open the instantiated canonical feature document immediately after bootstrapping a new feature package.
  Answers the question: where scope, design, verification, blockers, and canonical IDs for this feature live.
```
