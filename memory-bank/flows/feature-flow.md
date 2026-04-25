---
title: Feature Flow
doc_kind: governance
doc_function: canonical
purpose: "Defines the stage-based flow for feature documentation and the taxonomy of stable identifiers (REQ-*, CHK-*, STEP-*, etc.). Read when creating or maintaining a feature directory."
derived_from:
  - ../dna/governance.md
  - ../dna/frontmatter.md
canonical_for:
  - feature_directory_structure
  - feature_document_boundaries
  - feature_template_selection_rules
  - feature_flow_stages
  - feature_plan_gate_rules
  - feature_closure_rules
  - feature_identifier_taxonomy
  - feature_plan_identifier_taxonomy
  - feature_traceability_rules
  - feature_decomposition_principle
  - feature_grounding_gate
status: active
audience: humans_and_agents
---
# Feature Flow

This document defines the order in which feature artifacts appear. The agent must move a feature package through stages and must not create downstream artifacts before their upstream owner is ready.

## Package Rules

1. All documents for one feature live in `memory-bank/features/FT-XXX/`.
2. **Feature = vertical slice.** One feature is one unit of user value that passes through all affected system layers (UI, API, storage, infra). Horizontal slicing ("all endpoints", "the whole UI") is allowed only for purely infrastructure or refactoring tasks and must be explicitly justified through `NS-*`.
3. `feature.md` is the canonical owner of intent, delivery-scoped target outcome/KPI, design, and verification for the delivery unit.
4. `README.md` is created together with `feature.md` and remains the routing layer throughout the lifecycle.
5. `implementation-plan.md` is a derived execution document. It must not exist until the sibling `feature.md` is design-ready.
6. For canonical `feature.md`, feature-level `README.md`, and `implementation-plan.md`, use wrapper templates from `memory-bank/flows/templates/feature/`: the template file itself has `doc_function: template`, while the frontmatter/body of the instantiated document live inside the embedded template contract.
7. The meaning of stable identifiers (`REQ-*`, `NS-*`, `CHK-*`, `STEP-*`, etc.) is defined in the "Stable Identifiers" section below.
8. Acceptance scenarios (`SC-*`) cover the vertical slice end-to-end: from input event to observable result through all affected layers. Testing a separate layer in isolation is allowed as an implementation detail of the plan, but does not replace end-to-end acceptance.
9. **Task tracker link.** When creating a feature package, the agent must add links to `feature.md` and, once it exists, `implementation-plan.md` to the source task or ticket. This enables navigation from the task tracker to the specification without manual repository search.
10. If the feature is part of a larger initiative, `feature.md` may depend on a PRD from `memory-bank/prd/`, but the PRD does not replace the feature package itself.
11. If the feature creates a new durable project scenario or materially changes an existing one, the relevant `UC-*` in `memory-bank/use-cases/` must be created or updated before closure.

## Choosing The `feature.md` Template

`short.md` is allowed only when all conditions are true at the same time:

1. the feature can be described through `REQ-*`, `NS-*`, at most one `CON-*`, one `EC-*`, one `CHK-*`, and one `EVID-*`;
2. `feature.md` does not need `ASM-*`, `DEC-*`, `CTR-*`, `FM-*`, rollout/backout rules, or ADR-dependent design rules;
3. the change does not introduce or change an API, event, schema, file format, CLI, or env contract;
4. verification fits into one main check without quality slices and without multiple acceptance scenarios.

If at least one condition is violated, the agent must choose or upgrade to `large.md` before continuing. Upgrade is also mandatory if the feature started as `short.md` but, during work, required `ASM-*`, `DEC-*`, `CTR-*`, `FM-*`, more than one acceptance scenario, or more than one `CHK-*` / `EVID-*`.

## Lifecycle

```mermaid
flowchart LR
    DF["Draft Feature<br/>feature.md: draft<br/>delivery_status: planned<br/>plan: absent"] --> DR["Design Ready<br/>feature.md: active<br/>delivery_status: planned"]
    DR --> PR["Plan Ready<br/>implementation-plan.md: active"]
    PR --> EX["Execution<br/>delivery_status: in_progress<br/>plan: active"]
    DR --> CL["Cancelled<br/>delivery_status: cancelled<br/>plan: absent or archived"]
    PR --> CL
    EX --> DN["Done<br/>delivery_status: done<br/>plan: archived"]
    EX --> CL
```

## Transition Gates

Every gate is a set of verifiable predicates. A transition is allowed if and only if all predicates are true.

### Bootstrap Feature Package

- [ ] `README.md` is created from the `templates/feature/README.md` template
- [ ] `feature.md` is created from the `short.md` or `large.md` template
- [ ] `implementation-plan.md` is absent

### Draft → Design Ready

- [ ] `feature.md` → `status: active`
- [ ] the `What` section contains ≥ 1 `REQ-*` and ≥ 1 `NS-*`
- [ ] the `Verify` section contains ≥ 1 `SC-*`
- [ ] every `REQ-*` traces to ≥ 1 `SC-*` through the traceability matrix
- [ ] the `Verify` section contains ≥ 1 `CHK-*` and ≥ 1 `EVID-*`
- [ ] if the deliverable cannot be accepted without negative/edge coverage → ≥ 1 `NEG-*`

### Design Ready → Plan Ready

- [ ] the agent performed grounding: reviewed the current system state (relevant paths, existing patterns, dependencies) and recorded the result in the discovery context section of `implementation-plan.md`
- [ ] `implementation-plan.md` is created from the `templates/feature/implementation-plan.md` template
- [ ] `implementation-plan.md` → `status: active`
- [ ] `implementation-plan.md` contains ≥ 1 `PRE-*`, ≥ 1 `STEP-*`, ≥ 1 `CHK-*`, ≥ 1 `EVID-*`
- [ ] discovery context in `implementation-plan.md` contains: relevant paths, local reference patterns, unresolved questions (`OQ-*`), test surfaces, and execution environment

### Plan Ready → Execution

- [ ] `feature.md` → `delivery_status: in_progress`
- [ ] `implementation-plan.md` → `status: active`
- [ ] `implementation-plan.md` records the test strategy: automated coverage surfaces, required local/CI suites
- [ ] every manual-only gap has a reason, a manual procedure, and `AG-*` with an approval ref

### Execution → Done

- [ ] all `CHK-*` from `feature.md` have a pass/fail result in evidence
- [ ] all `EVID-*` from `feature.md` are filled with concrete carriers (file path, CI run, screenshot)
- [ ] automated tests for the change surface are added or updated
- [ ] required test suites are green locally and in CI
- [ ] every manual-only gap is explicitly approved by a human (approval ref in `AG-*`)
- [ ] simplify review is complete: code is minimally complex or complexity is justified by a link to `CON-*`, `FM-*`, or `DEC-*`
- [ ] if the feature adds a new stable flow or materially changes an existing project-level scenario, the relevant `UC-*` is created or updated and registered in `memory-bank/use-cases/README.md`
- [ ] `feature.md` → `delivery_status: done`
- [ ] `implementation-plan.md` → `status: archived`

### → Cancelled (from any stage after Draft)

- [ ] `feature.md` → `delivery_status: cancelled`
- [ ] `implementation-plan.md` is absent ∨ `status: archived`

## Boundary Rules

1. `feature.md` must contain `What`, `How`, and `Verify` sections.
2. `Verify` in `feature.md` defines the canonical test case inventory for the delivery unit: positive cases through `SC-*`, feature-specific negative coverage through `NEG-*` when needed, executable checks through `CHK-*`, and evidence through `EVID-*`.
3. If the feature depends on an ADR, `feature.md` links to the relevant file in `memory-bank/adr/` and accounts for its `decision_status`; `proposed` is not considered finalized design.
4. If the feature depends on a canonical use case, `feature.md` links to the relevant file in `memory-bank/use-cases/`. The use case remains the owner of trigger/preconditions/main flow/postconditions at the project level, while `feature.md` records only the slice-specific implementation.
5. `implementation-plan.md` remains a derived execution document: it references canonical IDs from `feature.md` or ADR, records test strategy for execution, required local/CI suites, and approval refs for manual-only gaps, and does not override scope, architecture, blockers, acceptance criteria, or evidence contract.
6. If scope, architecture, acceptance criteria, or evidence contract change, update `feature.md` or ADR first, then the downstream plan.
7. If a numeric target threshold applies only to one delivery unit, the canonical owner is the corresponding `feature.md`. Such a KPI can be elevated into a project-level document only after it becomes a shared upstream fact for multiple features.
8. A good `implementation-plan.md` starts with discovery context: relevant paths, local reference patterns, unresolved questions, test surfaces, and execution environment must be recorded before sequencing changes.
9. For risky, irreversible, or externally effective actions, `implementation-plan.md` must explicitly describe human approval gates and not hide them inside prose for a step.

## Test Ownership Summary

Canonical testing policy lives in [../engineering/testing-policy.md](../engineering/testing-policy.md). Below is a summary sufficient to create a feature package without opening the policy document.

1. **Canonical test cases** for a delivery unit are defined in `feature.md` through `SC-*`, feature-specific `NEG-*`, `CHK-*`, and `EVID-*`. `implementation-plan.md` owns only execution strategy: which suites to add, which gaps are temporarily manual-only, and why.
2. **Sufficient coverage** = the main changed behavior, new or changed contracts, critical failure modes from `FM-*`, and feature-specific negative/edge scenarios are covered if they change the verdict. Line coverage percentage alone is insufficient.
3. **Manual-only is allowed** only as an explicit exception (live infra, hardware, nondeterministic environment). For each gap: reason, manual procedure or `EVID-*`, owner follow-up, and approval ref through `AG-*`.
4. **By Design Ready**, `feature.md` already records test case inventory: at least one `SC-*`, traceability to `REQ-*`. By `Done`, automated tests are added and required suites are green locally and in CI.
5. **Simplify review** is a separate pass after functional tests and before closure. The goal is to ensure code is minimally complex. Three similar lines are better than a premature abstraction. Complexity is justified only with a link to `CON-*`, `FM-*`, or `DEC-*`.
6. **Verification context separation** means functional verification, simplify review, and acceptance test are three logically separate passes. Between passes, the agent states conclusions before starting the next one. For short features this may happen in one session, but simplify review is not skipped.

## Stable Identifiers

### Feature IDs

| Prefix | Meaning | Used in |
| --- | --- | --- |
| `MET-*` | outcome metrics | `feature.md` |
| `REQ-*` | scope and required capabilities | `feature.md` |
| `NS-*` | non-scope | `feature.md` |
| `ASM-*` | assumptions and working premises | `feature.md` |
| `CON-*` | constraints | `feature.md` |
| `DEC-*` | blocking decisions | `feature.md` |
| `NT-*` | do-not-touch / explicit change boundaries | `feature.md` |
| `INV-*` | invariants | `feature.md` |
| `CTR-*` | contracts | `feature.md` |
| `FM-*` | failure modes | `feature.md` |
| `RB-*` | rollout / backout stages | `feature.md` |
| `EC-*` | exit criteria | `feature.md` |
| `SC-*` | acceptance scenarios | `feature.md` |
| `NEG-*` | negative / edge test cases | `feature.md` |
| `CHK-*` | checks | `feature.md`, `implementation-plan.md` |
| `EVID-*` | evidence artifacts | `feature.md`, `implementation-plan.md` |
| `RJ-*` | rejection rules | `feature.md`, `implementation-plan.md` |

### Plan IDs

| Prefix | Meaning | Used in |
| --- | --- | --- |
| `PRE-*` | preconditions | `implementation-plan.md` |
| `OQ-*` | unresolved questions / ambiguities | `implementation-plan.md` |
| `WS-*` | workstreams | `implementation-plan.md` |
| `AG-*` | approval gates for risky actions | `implementation-plan.md` |
| `STEP-*` | atomic steps | `implementation-plan.md` |
| `PAR-*` | parallelizable blocks | `implementation-plan.md` |
| `CP-*` | checkpoints | `implementation-plan.md` |
| `ER-*` | execution risks | `implementation-plan.md` |
| `STOP-*` | stop conditions / fallback | `implementation-plan.md` |

### Required Minimum

1. Any canonical `feature.md` uses at least `REQ-*`, `NS-*`, `SC-*`, `CHK-*`, `EVID-*`.
2. Any `feature.md` with `status: active` defines at least one explicit test case through `SC-*`.
3. A short feature additionally allows only the minimal set described in `memory-bank/flows/templates/feature/short.md`.
4. A large feature may use the extended set of feature IDs as needed.
5. Any `implementation-plan.md` uses at least `PRE-*`, `STEP-*`, `CHK-*`, `EVID-*`; when ambiguity or human approval gates exist, `OQ-*` and `AG-*` are used.

### Traceability Contract

1. Scope in `feature.md` is recorded through `REQ-*`, non-scope through `NS-*`.
2. Verify in `feature.md` links `REQ-*` to test cases through `Acceptance Scenarios`, feature-specific `NEG-*`, `Traceability matrix`, `Test matrix`, and `Evidence contract`.
3. `implementation-plan.md` references canonical IDs from `feature.md` in the `Implements`, `Verifies`, and `Evidence IDs` columns.
4. If sequencing is blocked by unknowns, the plan records them as `OQ-*` instead of hiding them in prose.
5. If execution requires human approval for risky actions, the plan records this through `AG-*`.
6. If an ID starts being used as a stable entity, its meaning must be compatible with this document.
