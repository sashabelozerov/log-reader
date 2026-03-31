# Log Reader

Минимальный Rails 8 проект для локальной разработки в Docker с PostgreSQL.

## Требования

- Docker
- Docker Compose

## Запуск

```bash
docker compose up --build
```

Приложение будет доступно на `http://localhost:3000`.

## Полезные команды

```bash
docker compose up --build
docker compose down
docker compose down -v
docker compose run --rm web bundle exec rails db:prepare
docker compose run --rm web bundle exec rails console
docker compose run --rm web bundle exec rspec
```

## PostgreSQL

По умолчанию используется контейнер `db` c PostgreSQL 17 и следующими параметрами:

- `DATABASE_HOST=db`
- `DATABASE_PORT=5432`
- `DATABASE_USERNAME=postgres`
- `DATABASE_PASSWORD=postgres`
- `DATABASE_NAME=log_reader_development`
