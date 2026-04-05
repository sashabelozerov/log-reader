# Complete Multi-File Log Search

## Goal

Queries currently return only a subset of matching log entries (e.g., data from a single file), even when additional matching entries exist in other files within the same date/time range, resulting in incomplete results (up to 100% of relevant entries missing in test datasets).

Desired outcome: users can retrieve a complete set of matching log entries within the specified date/time range, regardless of how the data is stored, validated against predefined test datasets with expected result counts.

This functionality is required to support testing with representative datasets ahead of the upcoming release, where production-scale data will be introduced.

## Target Users

Backend developers and SREs who need to search logs for debugging and incident investigation.

## Domain Context

- Logs are stored in multiple json.gz files, typically partitioned by date and/or time.
- Log files are partitioned by time ranges, which can be used to identify relevant data segments.

## Technical Context

- Current implementation supports search only in a single mock file (db/sample_logs.json).
- Logs are stored locally in a directory (not in a database or external service).
- Existing search logic assumes a single data source.
- The system must determine which log files may contain relevant entries based on their associated time ranges and storage structure.

## Acceptance Criteria

- Users can retrieve logs across multiple files for any user-specified time range within the configured log retention period (as defined in system configuration and exposed via documentation; queries outside this period return an empty result set without error).
- Results include all matching entries (via pagination) within the range, matching the expected result counts defined for representative datasets.
- If a file is corrupted or unreadable, the system skips the file and returns results from remaining files. The response includes a field indicating that some files were skipped.

## Requirements

- Support searching across multiple log files in a specified local directory.
- The system must select only those files that contain data within the requested date/time range.
- Parse and aggregate log entries from all selected files.
- The system returns only log entries that match the query filters and fall within the specified date/time range.
- Combined results are sorted by timestamp in ascending order; entries with identical timestamps preserve their original relative order.
- Maintain compatibility with existing search interface (no breaking changes).
- Handle edge cases: if a file is corrupted or unreadable, skip the file, log an error, and continue processing remaining files without failing the entire request.
- The system imposes a limit of 50 returned log entries per request and supports pagination, allowing users to retrieve the full result set across multiple pages.

## Out of Scope

- Changing log storage format or migrating to a database.
- Real-time log streaming or ingestion.
- Advanced indexing or performance optimizations (e.g., search engines like Elasticsearch).
- UI changes beyond what is required to support date/time filtering input.
