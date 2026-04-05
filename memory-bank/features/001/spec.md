Brief: memory-bank/features/001/brief.md

## Goal
Allow users to retrieve the complete set of matching log entries across all files in tmp/data whose filename-encoded interval overlaps the search interval (date/time range).

## Scope
- Included: search across multiple local `json.gz` log files, select only files whose time ranges overlap the requested range, aggregate and filter matching entries, return results in ascending timestamp order with stable ordering, support pagination with a 50-entry per-request limit, skip unreadable or corrupted files while reporting that some files were skipped, validate behavior against fixture datasets with expected result counts.
- Excluded: changing the log storage format, migrating logs to a database or external service, real-time ingestion or streaming, advanced indexing or search-platform integrations, UI changes beyond the search form results. Loading state is not applicable because this feature defines backend/API behavior only and does not change client-side async UX.

## Requirements
1. Searchable files are all matching files under tmp/data whose filename-encoded [start,end] interval overlaps the requested range, not just a single mock file.
2. The system must select only files whose associated time ranges overlap the user-specified search range.
3. The system must parse and aggregate entries from all selected files and return only entries that both match the query filters and fall within the requested date/time range.
4. Combined results are sorted by timestamp asc, then file name asc, then line number asc; this defines deterministic order for equal timestamps.
5. Public method SearchController#index must accept params from, to, page, q. Response JSON: results:Array<LogEntry>, page:Integer (requested 1-based page), total_count:Integer (all matches before pagination), skipped_files:Boolean
6. If the requested date/time range falls outside the configured log retention period, the system must return HTTP 200 with results=[], total_count=0, skipped_files=false.
7. If a file is corrupted or unreadable, the system must skip that file, continue processing remaining files. If at least one selected file is skipped, response must include skipped_files: true; otherwise skipped_files: false.
8. The system must return no more than 50 log entries per request and must support pagination so users can retrieve the complete result set across multiple pages. Pagination must be deterministic: for equal timestamps, tie-break by file name ascending, then by line order within file.
9. The following mandatory fixture datasets must be covered by automated tests:
  - Dataset fixtures/live_small => expected total 73
  - Dataset fixtures/corrupted_one_file => expected total 51 and skipped_files=true
10. Add automated tests for multi-file range selection, stable ordering, pagination, corrupted-file skip, and retention-out-of-range empty result.
11. Log filename format example: 2026-04-01T000000-2026-04-01T010000.json.gz
12. Examples of log entries inside .json.gz file:

{"timestamp":"2026-04-01 00:09:20.138","source_id":"6790e9557d64dce7d6bd1591","hostname":"webdj-698b6c8b49-rlvfh","group":"delayed_job","severity":"info","message":"2026-04-01T00:09:20+0000: [Worker(delayed_job.3 host:webdj-698b6c8b49-rlvfh pid:271108)] Job Showings::Export::AddRentManagerEventJob [4f2075e3-36ef-4663-a17a-bff45f77dc0a] from DelayedJob(showing_export) with arguments: [{\"_aj_globalid\"=>\"gid:\/\/rails-app\/Showing\/77712918\"}, {\"_aj_serialized\"=>\"ActiveJob::Serializers::SymbolSerializer\", \"value\"=>\"auto_reply_text\"}] (id=2126928132) (queue=showing_export) MEMORY ALLOCATION AFTER RUN PID: 271108 (1055.21 MB)\n","attributes":{}}

{"timestamp":"2026-04-01 00:09:20.101","source_id":"6790e9557d64dce7d6bd1591","hostname":"web-84b5568485-nkj4l","group":"production","severity":"info","message":"{\"method\":\"GET\",\"path\":\"\/branding.css\",\"format\":\"css\",\"controller\":\"BrandingCssController\",\"action\":\"index\",\"status\":200,\"allocations\":3232,\"duration\":11.27,\"view\":0.29,\"db\":8.34,\"uuid\":\"94240526-b077-4588-b34d-10517aab649a\",\"remote_ip\":\"146.75.146.29\",\"pid\":32129,\"user_identity\":\"Guest\",\"params\":{\"listing_uid\":\"636622b0fc\",\"format\":\"css\"}}\n","attributes":{"action":"index","controller":"BrandingCssController","method":"GET","params.format":"css","remote_ip":"146.75.122.22","uuid":"94240526-b077-4588-b34d-10517aab649a","user_identity":"Guest","format":"css","params.listing_uid":"636622b0fc","path":"\/branding.css","pid":"32129","status":"200","allocations":"3232","db":"8.34","view":"0.29","duration":"11.27"}}

13. Retention period is defined by config.x.log_reader.retention_start and retention_end.
14. Searchable files are all files in tmp/data. Files whose names do not match the expected interval pattern are ignored and do not set skipped_files=true.
15. Parameters from/to have format YYYY-MM-DD HH:MM:SS(.mmm) UTC. Search interval is half-open: [from, to). Entries with timestamp == to are excluded. Request is valid only if from < to.

## States and Errors:
- Success: 200, results, page, total_count, skipped_files
- Empty without skipped files: 200, results=[], total_count=0, skipped_files=false
- If tmp/data cannot be listed, return 500 and do not treat it as skipped_files. Response body: { message: "Cannot read log source" }.
- Empty with skipped files: 200, results=[], total_count=0, skipped_files=true
- Validation errors:
  - invalid datetime format
  - missing required params (from, to, q).
  - q must be non-empty.
  - invalid page (examples: 'abc', '0', '-1')
  - if from>=to
  Return 422 with Rails 8.1 response body for validation errors: { errors: [{ field: "from", code: "invalid_format" }] }
- If page > last_page, return 200 with results=[], total_count=<full count>, page=<requested>, skipped_files=<computed>
- Partial success: 200 + skipped_files=true if some files are skipped.
- For unhandled exceptions return HTTP 500 with { message: "Internal Server Error" }.
- Malformed files:
  - unreadable file
  - gzip decompression error
  - invalid JSON line => skip file
  - entry without timestamp => skip file
  200, results, page, total_count, skipped_files=true

## Invariants
- The public interface for this feature is exactly GET /search.json with params q, from, to, page. If page is omitted, default to 1. No other request fields are part of this feature.
- A single unreadable or corrupted file must not fail the entire search request.
- Each response page must contain at most 50 returned log entries.

## Acceptance Criteria
- [ ] Given fixture live_small and GET /search.json?q=auto_reply_text&from=2026-04-01 00:00:00 UTC&to=2026-04-01 01:00:00 UTC&page=1, response status is 200, total_count is 73, results.length is 50, skipped_files is false.
- [ ] Given GET /search.json with range fully outside retention, response status is 200, results=[], total_count=0, skipped_files=false, and page equals requested page.
- [ ] FileSelector includes every file whose filename interval overlaps [from, to), including partial overlap on the left boundary:
    Given range 2026-04-01 00:10:00 UTC..2026-04-01 02:10:00 UTC, FileSelector returns ["2026-04-01T000000-2026-04-01T010000.json.gz", "2026-04-01T010000-2026-04-01T020000.json.gz", "2026-04-01T020000-2026-04-01T030000.json.gz"]
- [ ] When all pages are retrieved, the total number of returned entries matches the expected result counts for fixtures/live_small and fixtures/corrupted_one_file.
- [ ] Returned entries is a case-insensitive substring match against message, hostname, group, and severity, are ordered by ascending timestamp. For equal timestamps, order by file name asc, then line number asc.
- [ ] A single response returns no more than 50 entries and pagination allows retrieval of the full result set.
- [ ] If one or more files are corrupted or unreadable, the system skips them, returns results from remaining files, and marks that some files were skipped in the response.
- [ ] Tests pass for Dataset fixtures/live_small => expected total 73
- [ ] Tests pass for Dataset fixtures/corrupted_one_file => expected total 51 and skipped_files=true

## Constraints
- Do not change the log storage format or move log storage into PostgreSQL, SQLite, S3, Athena, or another external system.
- Do not introduce real-time ingestion, streaming, or heavy search/indexing platforms.
- Implementation may add POROs under app/lib or app/models but must not introduce new top-level architectural layers.
- Prefer POROs and stream-based processing for parsing and search logic.
- No new gems are allowed for this feature.
