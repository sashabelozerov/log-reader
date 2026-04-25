---
title: Project Problem Statement
doc_kind: domain
doc_function: canonical
purpose: Canonical description of the product, problem space, and target outcomes. Read before feature specs to avoid repeating shared context in every delivery unit.
derived_from:
  - ../dna/governance.md
status: active
audience: humans_and_agents
canonical_for:
  - project_problem_statement
  - product_context
  - top_level_outcomes
---

# Project Problem Statement

This document records the shared product context for the project. Feature documents should link to it instead of rewriting the same background every time.

A PRD, when needed, does not replace this document. It refines a specific initiative relative to the already recorded project-wide context.

## Boundary With PRD

- `domain/problem.md` — project-wide context: product, key workflows, top-level outcomes, and durable constraints.
- `prd/PRD-XXX-short-name.md` — initiative layer: which product problem is being addressed now, for which users, and with what scope.
- If a new document only repeats the general project background and does not introduce initiative-specific scope, do not create a PRD.

## Product Context

A web service for searching through archived logs stored in object storage (for example, AppSignal long-term storage in S3 in json.gz format). The user selects a time range and a text query, after which the service finds matching records and displays them in a convenient interface. The project is aimed at scenarios where logs have already been offloaded to long-term storage, but a full stack like OpenSearch or Loki is too complex and expensive for occasional use.

Target audience: developers who need to occasionally investigate incidents and search for events in logs from past periods (day, week, month).

Goal: to provide a simple and cost-effective tool for working with archived logs, offering basic search and filtering capabilities, and which can be adapted to specific project needs when necessary.

## Core Workflows

- `WF-01` Search archived logs for an incident window. A developer enters a text query and UTC time range, then reviews matching log entries across all relevant archived log files.
- `WF-02` Page through complete search results. A developer retrieves additional pages without losing deterministic ordering or missing matches from overlapping log files.

## Outcomes

| Metric ID | Metric | Baseline | Target | Measurement method |
| --- | --- | --- | --- | --- |
| `MET-01` | Complete matching results across archived files | Current search can miss matches when relevant records are spread across multiple files | For representative datasets, total_count matches the expected count across all files in the requested range | Automated RSpec fixtures with known expected result counts |
| `MET-02` | Usable incident search response | Developers need an occasional, low-cost way to inspect historical logs without running a full search platform | A developer can submit a query and time range, receive timestamp-ordered results, and page through the full result set | Request specs for GET /search.json and manual local verification in the Rails UI/API |

## Constraints

- `PCON-01` Archived logs remain the source of truth. Features must search existing log files in object/local storage without introducing a separate ingestion pipeline or moving log data into a database.
- `PCON-02` The product is optimized for occasional, on-demand investigation. Avoid always-on infrastructure and heavy search platforms such as OpenSearch, Loki, or ClickHouse.
- `PCON-03` Log processing must be stream-oriented. Features must not require loading complete archives into memory before filtering.
- `PCON-04` Integrations must stay optional and low-cost. S3 is the primary long-term storage target, Athena may be used only where it simplifies optional querying, and local development must continue to work without cloud services.

## Source Documents

- No upstream sources yet
