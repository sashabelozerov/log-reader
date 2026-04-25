---
title: Coding Style
doc_kind: engineering
doc_function: convention
purpose: Template coding style document. After copying, record the real project-specific code and tooling conventions here.
derived_from:
  - ../dna/governance.md
status: active
audience: humans_and_agents
---

# Coding Style

## General Rules

- File, module, and directory names must follow the rules of the project's primary language.
- Comments are added only where the why or boundary condition would be hard to understand without them.
- Prefer minimal local complexity over premature abstractions.
- Generated code, vendored code, and migrations follow separate rules if the project defines them.

## Ruby

- Ruby on Rails 8.1
- PostgreSQL
- AWS S3 (log storage)
- Standard Rails MVC structure
- Use POROs for log parsing and search logic
- Stream processing for logs (no full in-memory loading)
- Prefer built-in Rails tools over external gems
- No new gems without clear need

## Frontend

- Minimal frontend (Haml + basic JS, no heavy frameworks)
- All new views and partials must use Haml (`.html.haml`), not ERB
- Haml style: 2-space indentation, `%tag.class` shorthand, Ruby helpers via `=`, control flow via `-`
- Keep partials small and presentational; avoid embedding non-trivial business logic in templates

## Change Discipline

- Do not rewrite unrelated code just for consistency unless the task requires it.
- For touch-up changes, follow the file's existing local style unless there is an explicit conflict with a canonical rule.
- If the project is transitioning between two stacks or styles, record the migration rule explicitly instead of leaving it to guesswork.
