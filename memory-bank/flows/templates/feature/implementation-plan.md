---
title: FT-XXX Feature Template - Implementation Plan
doc_kind: feature
doc_function: template
purpose: Governed wrapper template for an implementation plan. Records how to instantiate an execution document without redefining scope, architecture, or acceptance criteria, and without mixing the wrapper with the target `implementation-plan.md`.
derived_from:
  - ../../feature-flow.md
  - ../../../dna/frontmatter.md
  - ../../../engineering/testing-policy.md
status: active
audience: humans_and_agents
template_for: feature
template_target_path: ../../../features/FT-XXX/implementation-plan.md
---

# Implementation Plan

This file describes the wrapper template. The instantiated `implementation-plan.md` lives below as an embedded contract and is copied without wrapper frontmatter and history.

## Wrapper Notes

Requirements, design, blocker state, and acceptance criteria are defined in the sibling `feature.md`. This document defines only work sequencing and execution checkpoints.
In the created feature package, the sibling `feature.md` must be instantiated from a canonical feature template in `memory-bank/flows/templates/feature/`.

Create this document only after the sibling `feature.md` has been moved to `status: active`. While the plan is still being formed, `implementation-plan.md` itself may remain in `status: draft`; before the feature moves to `delivery_status: in_progress`, the plan must become `status: active`.

When the feature moves to `delivery_status: done` or `delivery_status: cancelled`, `implementation-plan.md` is archived if it is no longer used as a working execution document.

The document must be executable without additional interpretation. If a step cannot be linked to canonical IDs, an artifact, a check, or an explicit manual procedure, the step is underspecified.
The plan must be grounded in the current repository state: first record relevant modules, local patterns, open questions, and execution environment, and only then describe change sequencing.
The plan must explicitly record which automated tests will be added or updated for the change surface, which suites must be green locally and in CI, and which gaps temporarily remain manual-only with justification and approval ref.

For links inside the plan, use stable identifiers from the taxonomy in [../../feature-flow.md#stable-identifiers](../../feature-flow.md#stable-identifiers).

If an unknown changes scope, architecture, acceptance criteria, blocker state, or evidence contract, it is first raised upstream in the sibling `feature.md` or ADR and only then appears in the plan.

## Instantiated Frontmatter

```yaml
title: "FT-XXX: Implementation Plan"
doc_kind: feature
doc_function: derived
purpose: "Execution plan for implementing FT-XXX. Records discovery context, steps, risks, and test strategy without redefining canonical feature facts."
derived_from:
  - feature.md
status: draft
audience: humans_and_agents
must_not_define:
  - ft_xxx_scope
  - ft_xxx_architecture
  - ft_xxx_acceptance_criteria
  - ft_xxx_blocker_state
```

## Instantiated Body

```markdown
# Implementation Plan

## Current Plan Goal

Which delivery outcome this plan must produce.

## Current State / Reference Points

Which existing files, modules, commands, or documents the agent must study before starting changes. This section records grounding in the current repository state and local patterns that must not be ignored.

| Path / module | Current role | Why relevant | Reuse / mirror |
| --- | --- | --- | --- |
| `path/to/module` | What this artifact already does | Why planning correctly is impossible without it | Which pattern, helper, command, or contract must be mirrored |

## Test Strategy

Which test surfaces must be updated during implementation. This section records expected automated coverage, required local/CI gates, and manual-only exceptions for the change surface without redefining canonical test cases from `feature.md`.

| Test surface | Canonical refs | Existing coverage | Planned automated coverage | Required local suites / commands | Required CI suites / jobs | Manual-only gap / justification | Manual-only approval ref |
| --- | --- | --- | --- | --- | --- | --- | --- |
| `path/or/behavior` | `REQ-01`, `SC-01`, `NEG-01`, `CHK-01` | What is covered now | Which suite, test type, or deterministic check must be added or updated | Which commands or suites must be green locally | Which jobs or suites must be green in CI | What still remains manual-only and why | `AG-01` / review link / `none` |

## Open Questions / Ambiguities

Which unknowns remain after discovery. If a question changes upstream semantics, it must not be silently resolved in an execution step.

| Open Question ID | Question | Why unresolved | Blocks | Default action / escalation owner |
| --- | --- | --- | --- | --- |
| `OQ-01` | What exactly is unknown | Why this has not been proven yet | `STEP-02` / `WS-1` / whole plan | What we do by default and who decides on escalation |

## Environment Contract

Which execution environment is acceptable for the plan: setup, test commands, env vars, permissions, mocks, external dependencies, and other operational assumptions.

| Area | Contract | Used by | Failure symptom |
| --- | --- | --- | --- |
| setup | Which environment preparation is required | `STEP-01`, `STEP-02` | Which symptom shows the environment is invalid |
| test | Which command or procedure is the reference verification for this stage | `CHK-01` | What counts as unreliable verification |
| access / network / secrets | Which access, domains, keys, or sandbox assumptions are needed | `STEP-03` | When work must stop and escalate |

## Preconditions

What must be ready before work starts: data, access, ADR, environment, agreements. Each row links to a canonical ref and does not restate its meaning in its own words.

| Precondition ID | Canonical ref | Required state | Used by steps | Blocks start |
| --- | --- | --- | --- | --- |
| `PRE-01` | `ASM-01` / `DEC-01` / `CON-01` / ADR path | Which upstream state is acceptable for starting | `STEP-01`, `STEP-02` | yes / no |

## Workstreams

Break the work into independent streams with an explicit result for each.

| Workstream | Implements | Result | Owner | Dependencies |
| --- | --- | --- | --- | --- |
| `WS-1` | `REQ-01`, `CTR-01` | What must appear | human / agent / either | What blocks start or completion |

## Approval Gates

Which actions must not be performed without explicit human confirmation. Use this section for risky, irreversible, expensive, or externally effective operations.

| Approval Gate ID | Trigger | Applies to | Why approval is required | Approver / evidence |
| --- | --- | --- | --- | --- |
| `AG-01` | Which step or symptom requests approval | `STEP-03` / `WS-2` | Why autonomous continuation is not allowed | Who approves and how it is recorded |

## Work Sequence

Describe execution as atomic steps. Each step must be small enough to verify and, if needed, roll back or stop without the change surface spreading.

| Step ID | Actor | Implements | Goal | Touchpoints | Artifact | Verifies | Evidence IDs | Check command / procedure | Blocked by | Needs approval | Escalate if |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| `STEP-01` | human / agent / either | `REQ-01`, `REQ-02`, `CTR-01` | What we do at this step | Which files, services, or data we touch | What must appear after the step | `CHK-01` | `EVID-01` | How completion is confirmed | `PRE-01`, `OQ-01` | `AG-01` / `none` | When continuation requires escalation |

## Parallelizable Work

Which steps or workstreams can run in parallel without conflict over the change surface.

- `PAR-01` What can run in parallel.
- `PAR-02` What cannot be parallelized because of a shared write surface.

## Checkpoints

Which intermediate points must be passed before rollout or handoff.

| Checkpoint ID | Refs | Condition | Evidence IDs |
| --- | --- | --- | --- |
| `CP-01` | `STEP-01`, `CHK-01` | Which intermediate state must be proven | `EVID-01` |

## Execution Risks

Which practical risks may disrupt timing or require replanning.

| Risk ID | Risk | Impact | Mitigation | Trigger |
| --- | --- | --- | --- | --- |
| `ER-01` | What can go wrong | What it breaks | What we do in advance | Which signal activates mitigation |

## Stop Conditions / Fallback

When the plan must stop or roll back to a safe state.

| Stop ID | Related refs | Trigger | Immediate action | Safe fallback state |
| --- | --- | --- | --- | --- |
| `STOP-01` | `DEC-01`, `RJ-01` | Which symptom makes us stop | What we do immediately | Which state we roll back to or freeze at |

## Ready For Acceptance

Which conditions must be met to consider the plan exhausted and move to final acceptance through the `Verify` section in the sibling `feature.md`.
```
