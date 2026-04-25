---
title: Git Workflow
doc_kind: engineering
doc_function: convention
purpose: Template git workflow document. After copying, record the project's real branch names, commit rules, and PR expectations.
derived_from:
  - ../dna/governance.md
status: active
audience: humans_and_agents
---

# Git Workflow

## Default Branch

`main` branch is a primary branch.

## Commits

- Present-tense, concise (`fix: normalize cache key`)
- If the project requires issue refs in commit messages, record that explicitly
- If auto-close keywords are allowed, list them
- If squash merge is required or forbidden, state that here

## Pull Requests

- The project's canonical local checks must be green before a PR
- The PR title must be short and specific
- The body should record what changed, how it was verified, and which risks or manual steps remain

## Worktrees

If the project uses worktrees, record:

- where they are created;
- whether a bootstrap script is required after `git worktree add`;
- which directories are forbidden for temporary work.

If worktrees are not used, this section can be removed during adaptation.
