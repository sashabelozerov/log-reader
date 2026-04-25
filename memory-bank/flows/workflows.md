---
title: Task Workflows
doc_kind: governance
doc_function: canonical
purpose: Task routing by type and the base development cycle. Read when receiving a new task to choose an approach.
derived_from:
  - ../dna/governance.md
  - feature-flow.md
canonical_for:
  - task_routing_rules
  - base_development_cycle
  - workflow_type_selection
  - autonomy_gradient
status: active
audience: humans_and_agents
---

# Task Workflows

## Base Cycle

Every workflow is a chain of repetitions of one cycle:

```text
Artifact → Review → Polish
                 → Decompose
                 → Accepted
```

An artifact is what is created at each stage: specification, design document, plan, code, PR, runbook.

## Human Involvement Gradient

The closer the work is to business requirements, the more human involvement it needs. The closer it is to code and local verification, the more autonomously the agent works.

```text
Business requirements  ← human  |  agent →  Code
  PRD, Use Cases          Spec, Plan          PR, Tests
```

## Workflow Types

### 1. Small Feature

When:

- the task is clear;
- scope is local;
- the solution fits in one session or one compact change set.

Flow:

`issue/task -> routing -> implementation -> review -> merge`

### 2. Medium Or Large Feature

When:

- it affects several layers;
- it requires design choices;
- checkpoints and an explicit execution plan are needed.

Flow:

`issue/task -> spec -> feature package -> implementation plan -> execution -> review -> handoff`

### 3. Bug Fix

Sources can vary: error tracker, support, QA, a direct user report, or incident analysis.

Flow:

`report -> reproduction -> analysis -> fix -> regression coverage -> review`

### 4. Refactoring

Separate at least three classes:

- along the way during a delivery task;
- exploratory;
- systemic, with a large change surface.

Exploratory and systemic refactoring usually require an explicit plan and checkpoints.

### 5. Incident / PIR

Flow:

`incident -> timeline -> root cause analysis -> fixes -> prevention work`

Here a human usually confirms the RCA and priorities for follow-up tasks.

## Routing Rules

Use the smallest workflow that does not lose control over risk.

- If the task is small and clear, do not inflate it into a large feature package.
- If the task changes a contract, rollout, or requires approvals, elevate it to feature flow.
- If comments do not decrease from iteration to iteration, the problem may be upstream rather than in the code.
