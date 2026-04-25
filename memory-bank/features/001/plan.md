## Summary
Replace the current sample-data HTML search flow with a real multi-file log search backend for `GET /search.json`. The implementation should scan `tmp/data`, select files whose filename intervals overlap the requested half-open range `[from, to)`, stream and filter entries across all selected `.json.gz` files, and return deterministic paginated JSON responses with `results`, `page`, `total_count`, and `skipped_files`.

## Current Baseline
- `app/models/log_search.rb` reads a single `db/sample_logs.json` file into memory and returns reverse-chronological results.
- `app/controllers/logs_controller.rb` renders HTML and only permits `from`, `to`, `query`.
- `config/routes.rb` exposes only `GET /logs`.
- Required fixture datasets and retention config are not present in the repo yet, so they must be added as part of this feature.

## Proposed Design

### 1. Public API and request validation
- Add `SearchController#index` as the feature entry point for `GET /search.json`.
- Accept only `q`, `from`, `to`, `page`; default `page` to `1`.
- Validate:
  - `from`, `to`, `q` are present
  - `q` is non-empty after trimming
  - `from` and `to` match `YYYY-MM-DD HH:MM:SS(.mmm) UTC`
  - `from < to`
  - `page` is a positive integer
- Return `422` with `{ errors: [{ field:, code: }] }` for validation failures.
- Handle unexpected exceptions with `500 { message: "Internal Server Error" }`.

### 2. Retention-aware short-circuit
- Add `config.x.log_reader.retention_start` and `config.x.log_reader.retention_end` configuration values.
- Before listing files, compare the requested interval with retention.
- If the requested range is fully outside retention, return `200` with:
  - `results: []`
  - `total_count: 0`
  - `page: requested page`
  - `skipped_files: false`

### 3. File discovery and overlap selection
- Introduce a PORO such as `LogFileSelector` under `app/models` or `lib`.
- Responsibilities:
  - list files under `tmp/data`
  - ignore names that do not match `YYYY-MM-DDTHHMMSS-YYYY-MM-DDTHHMMSS.json.gz`
  - parse filename intervals as UTC
  - select files whose encoded interval overlaps requested `[from, to)`
- If `tmp/data` cannot be listed, return `500 { message: "Cannot read log source" }`.
- Do not mark ignored misnamed files as skipped.

### 4. Stream parsing and per-file fault tolerance
- Refactor `LogSearch` into orchestration over selected files rather than over in-memory sample rows.
- Add a streaming reader PORO, e.g. `LogFileReader`, that:
  - opens each `.json.gz`
  - iterates line-by-line through the decompressed stream
  - parses JSON per line
  - extracts and parses `timestamp`
  - yields normalized entries with metadata needed for deterministic sorting:
    - timestamp
    - original payload fields for the JSON response
    - file name
    - line number
- Treat the whole file as skipped when any of these occur:
  - unreadable file
  - gzip decompression error
  - invalid JSON line
  - entry without timestamp
- Continue processing remaining files and compute `skipped_files` as `true` if any selected file was skipped.

### 5. Search filtering and ordering
- Filter entries to those where:
  - `timestamp` is within `[from, to)`
  - query `q` matches case-insensitive substring in `message`, `hostname`, `group`, or `severity`
- Sort combined results by:
  - `timestamp` ascending
  - `file name` ascending
  - `line number` ascending
- Keep ordering deterministic across pages.

### 6. Pagination and response shaping
- Enforce fixed page size of `50`.
- Compute `total_count` before pagination.
- Return empty `results` with `200` when `page > last_page`, preserving requested `page`, full `total_count`, and computed `skipped_files`.
- Response body shape:
  - `results: Array<LogEntry>`
  - `page: Integer`
  - `total_count: Integer`
  - `skipped_files: Boolean`
- Confirm the JSON shape for each result entry. The spec names `Array<LogEntry>` but does not enumerate exact fields, so the pragmatic choice is to return the parsed log entry fields from the source line, excluding internal tie-break metadata.

## Implementation Steps
1. Add retention config defaults (to `config/application.rb`) and any environment/test overrides needed for predictable specs.
2. Add route `GET /search.json`
3. Rewrite `app/views/logs/index.html.haml` with new `form_with` URL and new fields `q/from/to/page`.
4. Rewrite `app/controllers/logs_controller.rb`: leave only form rendering. `LogSearch` call can be removed.
5. Create `SearchController` with parameter validation, error mapping, and JSON rendering.
6. Add `LogFileSelector` to list candidate files and apply interval-overlap logic.
7. Add `LogFileReader` to stream `.json.gz` files safely and emit normalized entries with file and line metadata.
8. Replace or heavily refactor `LogSearch` with orchestration + filtering + deterministic sort.
9. Add pagination and `page` param to `LogSearch`.
10. Add query matching and deterministic sort logic across all files.
11. Add pagination logic with `PAGE_SIZE = 50` and support for out-of-range pages.
12. Remove reliance on `db/sample_logs.json` from the backend search path.
13. Update or remove old specs.
15. Add fixture datasets under a stable test location and wire specs to copy or point them into `tmp/data`:
  - spec/fixtures/live_small/...
  - spec/fixtures/corrupted_one_file/...
16. Add specs:
  - spec/requests/search_spec.rb
  - spec/models/log_file_selector_spec.rb
  - spec/models/log_file_reader_spec.rb
17. Update `README.md`: add info about config.x.log_reader.retention_start / retention_end, and API contract for /search.json

## Test Plan

### Request specs
- `200` for the acceptance request against `fixtures/live_small`:
  - `total_count = 73`
  - `results.length = 50`
  - `skipped_files = false`
- `200` for retention-out-of-range search with empty result and `skipped_files = false`
- `200` for corrupted dataset:
  - `total_count = 51`
  - `skipped_files = true`
- `200` for `page > last_page` with empty `results` and preserved `total_count`
- `422` for:
  - missing `from`
  - missing `to`
  - missing `q`
  - blank `q`
  - invalid datetime format
  - `from >= to`
  - invalid `page`
- `500` when `tmp/data` cannot be listed

### Unit specs
- `LogFileSelector` overlap behavior, including left and right partial overlaps and ignored malformed file names
- `LogFileReader` malformed-file handling and line metadata capture
- `LogSearch` deterministic ordering:
  - timestamp asc
  - file name asc for equal timestamps
  - line number asc within the same file
- pagination boundaries and full-count calculation
- case-insensitive matching across `message`, `hostname`, `group`, and `severity`

## Fixtures and Test Support
- Add required datasets:
  - `fixtures/live_small`
  - `fixtures/corrupted_one_file`
- Add test helpers to stage fixture files into `tmp/data` per example and clean up afterward.
- Include at least one dataset with:
  - multiple overlapping files
  - equal timestamps across files
  - equal timestamps within the same file
  - malformed filenames that should be ignored

## Risks and Decisions
- Full in-memory aggregation is acceptable for the current spec and fixture sizes, but the reader should still stream each file to avoid loading entire compressed files at once.
- Validation format is stricter than `Time.zone.parse`; use an explicit parser so invalid inputs reliably return `422`.
- The exact serialized fields of each `LogEntry` response are not fully specified. If this remains ambiguous during implementation, keep the source log fields intact and avoid exposing internal sort metadata.
