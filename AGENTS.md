See PROJECT.md for project description.

## Stack
Ruby on Rails 8.1, Haml, PostgreSQL, AWS S3 (log storage), AWS Athena (optional), SQLite (local metadata index), RSpec

## Key commands
- `docker compose up --build` — run up locally in docker container
- `docker compose down` — stop docker container
- `docker compose run --rm web bundle exec rails db:migrate` - migrate database
- `docker compose run --rm web bundle exec rspec` — run tests

## Conventions
- Standard Rails MVC structure, no service objects yet
- Use POROs for log parsing and search logic
- Stream processing for logs (no full in-memory loading)
- Prefer built-in Rails tools over external gems
- Minimal frontend (Haml + basic JS, no heavy frameworks)
- All new views and partials must use Haml (`.html.haml`), not ERB
- Haml style: 2-space indentation, `%tag.class` shorthand, Ruby helpers via `=`, control flow via `-`
- Keep partials small and presentational; avoid embedding non-trivial business logic in templates
- RSpec for tests, FactoryBot for fixtures
- No new gems without clear need

## Constraints
- No heavy log platforms like OpenSearch, Loki, ClickHouse
- No complex ingestion pipelines
- Optimize for simplicity and low cost over performance
- System should work in on-demand / session-based mode (no always-on infrastructure required)
- Don't implement auth
