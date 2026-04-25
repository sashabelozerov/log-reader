---
title: Release And Deployment
doc_kind: engineering
doc_function: canonical
purpose: Template document for the release process. Read when adapting versioning, changelog, deployment, and release verification to the project.
derived_from:
  - ../dna/governance.md
status: active
audience: humans_and_agents
---

# Release And Deployment

## Release Flow

Describe the real order of steps for the project.

Example:

1. bump version;
2. update changelog;
3. tag or release branch;
4. build artifacts;
5. deploy to staging;
6. smoke/acceptance;
7. production deploy.

## Release Commands

Record the project's canonical commands and explicit safety rules.

```bash
# Examples:
make release ENV=staging
make deploy ENV=production
gh release create vX.Y.Z
docker build -t registry/app:vX.Y.Z .
```

State explicitly:

- which environment variables are required;
- which environments require explicit approval;
- where the boundary sits between automated and manual release steps.

## Release Test Plan

For every release, it is useful to create a separate test plan.

**Format:** `release-v{VERSION}-test-plan.md`

**Minimum structure:**

```markdown
# Release Test Plan v{VERSION}

**Date:** YYYY-MM-DD
**Previous version:** v{PREV_VERSION}
**Current version:** v{VERSION}
**Environment:** <environment>

## Change Overview

| Issue | Title | Type | Priority |
| --- | --- | --- | --- |
| #XXXX | Task description | Feature/Fix/Refactoring/Tech debt | High/Medium/Low |

## Change Verification

- [ ] At least one test case is described for each major change set

## Smoke Tests

- [ ] Home page opens
- [ ] Primary user flow works
- [ ] Admin or internal path works
- [ ] Health endpoint responds successfully
```

## Rollback

For a real project, always record:

- what counts as the rollback unit;
- which path is the fastest safe rollback;
- who approves rollback in production;
- which data or migrations are irreversible.
