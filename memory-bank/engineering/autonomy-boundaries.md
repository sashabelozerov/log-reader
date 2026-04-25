---
title: Autonomy Boundaries
doc_kind: engineering
doc_function: canonical
purpose: Agent autonomy boundaries: what can be done without confirmation, where supervision is needed, and when to escalate.
derived_from:
  - ../dna/governance.md
canonical_for:
  - agent_autonomy_rules
  - escalation_triggers
  - supervision_checkpoints
status: active
audience: humans_and_agents
---

# Autonomy Boundaries

## Autopilot — Do Without Confirmation

- Edit code within the task scope
- Run local tests and linters
- Create branches and worktrees
- Read logs, metrics, and the error tracker
- Create and update internal documentation
- Create and update documentation in memory-bank

## Supervision — Do It, But Show A Checkpoint

- Architecture decisions, new services, and contract changes — show the plan before starting
- Database schema changes and data migrations — show the migration before running it
- Code or file deletion — show what is being deleted and why
- PR to the default branch — show the diff and test results
- Configuration, routing, or deployment contract changes — show the changes
- Decomposing a task into sub-issues — show the breakdown

## Escalation — Stop And Ask

- Unclear or contradictory business requirements
- Choosing between several equally valid approaches with different trade-offs
- Any actions in production or against live data
- Sending messages to users or external counterparties
- Changing payment, security, auth, or compliance-sensitive integrations
- Conflicting patterns in the codebase — do not guess; ask which one is correct
- The task goes beyond issue scope — do not expand it silently

## Escalation Rule

If comments or errors do not decrease after 2-3 iterations, the problem may be in upstream requirements, the plan, or environment constraints rather than in the code. In that case, the agent stops the loop and suggests returning to the previous stage.
