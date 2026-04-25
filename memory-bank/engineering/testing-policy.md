---
title: Testing Policy
doc_kind: engineering
doc_function: canonical
purpose: Describes the repository testing policy: mandatory test case design, requirements for automated regression coverage, and allowed manual-only gaps.
derived_from:
  - ../dna/governance.md
  - ../flows/feature-flow.md
status: active
canonical_for:
  - repository_testing_policy
  - feature_test_case_inventory_rules
  - automated_test_requirements
  - sufficient_test_coverage_definition
  - manual_only_verification_exceptions
  - simplify_review_discipline
  - verification_context_separation
must_not_define:
  - feature_acceptance_criteria
  - feature_scope
audience: humans_and_agents
---

# Testing Policy

## Stack

- RSpec for tests
- FactoryBot for fixtures

## Local commands

- `docker compose run --rm web bundle exec rails db:migrate RAILS_ENV=test` - migrate database
- `docker compose run --rm web bundle exec rspec` — run tests

## Core Rules

- Any behavior change that can be verified deterministically must receive automated regression coverage.
- Any new or changed contract must receive contract-level automated verification.
- Any bugfix must add a regression test for the reproducible scenario.
- Required automated tests count as covering the risk only if they pass locally and in CI.
- Manual-only verification is allowed only as an explicit exception and does not replace automated coverage where automation is realistic.

## Ownership Split

- Canonical test cases for a delivery unit are defined in `feature.md` through `SC-*`, feature-specific `NEG-*`, `CHK-*`, and `EVID-*`.
- `implementation-plan.md` owns only the execution strategy: which test surfaces will be added or updated, which gaps temporarily remain manual-only, and why.

## Feature Flow Expectations

Canonical lifecycle gates live in [../flows/feature-flow.md](../flows/feature-flow.md):

- by `Design Ready`, `feature.md` already records the test case inventory;
- by `Plan Ready`, `implementation-plan.md` contains `Test Strategy` with planned automated coverage and manual-only gaps;
- by `Done`, required tests are added, local commands are green, and CI does not contradict local verification.

## What Counts As Sufficient Coverage

- The main changed behavior and nearest regression path are covered.
- New or changed contracts, events, schemas, or integration boundaries are covered.
- Critical failure modes from `FM-*`, bug history, or acceptance risks are covered.
- Feature-specific negative/edge scenarios are covered if they change the verdict.
- Line coverage percentage alone is insufficient: scenario-level and contract-level coverage are required.
