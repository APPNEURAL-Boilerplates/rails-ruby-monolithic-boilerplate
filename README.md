# Rails Monolithic Boilerplate

A production-friendly Ruby on Rails modular-monolith boilerplate.

It is a single deployable Rails API app, but the application code is organized by feature module so it can grow cleanly without becoming a flat MVC folder.

## Stack

- Ruby 4.0.4
- Rails 8.1.3
- SQLite by default
- Puma
- Minitest
- Rack CORS
- Brakeman
- RuboCop Rails Omakase

## Architecture

```txt
route -> controller -> service -> repository/model
```

Example Users module:

```txt
app/modules/users/
├── user.rb              # Active Record model
├── users_controller.rb  # HTTP layer
├── service.rb           # Business logic
├── repository.rb        # Persistence boundary
└── serializer.rb        # Response mapping
```

## Features

```txt
✅ Rails API-only app
✅ Monolithic deployment
✅ Modular monolith folder layout
✅ Root endpoint
✅ Health endpoint
✅ Users example module
✅ SQLite persistence
✅ Active Record model and migration
✅ Request validation with model validations
✅ Centralized JSON error responses
✅ Request ID in every response
✅ CORS config
✅ Security headers
✅ 404 JSON handler
✅ 405 JSON handler
✅ Minitest integration tests
✅ Dockerfile
✅ docker-compose.yml
✅ AGENTS.md for Codex
```

## Quick start

```bash
bundle install
cp .env.example .env
bin/rails db:prepare
bin/rails server -b 0.0.0.0 -p 3000
```

Open:

```txt
http://localhost:3000
http://localhost:3000/health
http://localhost:3000/api/v1/users
```

## API routes

```txt
GET    /                         Root metadata
GET    /health                   Health check
GET    /api/v1/health            API health check
GET    /api/v1/users             List users
POST   /api/v1/users             Create user
GET    /api/v1/users/:id         Get user by ID
PATCH  /api/v1/users/:id         Update user
PUT    /api/v1/users/:id         Update user
DELETE /api/v1/users/:id         Delete user
```

## Example request

```bash
curl -X POST http://localhost:3000/api/v1/users \
  -H "content-type: application/json" \
  -H "accept: application/json" \
  -d '{"name":"Ada Lovelace","email":"ada@example.com"}'
```

## Response format

Success:

```json
{
  "ok": true,
  "data": {},
  "requestId": "..."
}
```

Error:

```json
{
  "ok": false,
  "error": {
    "code": "NOT_FOUND",
    "message": "The requested endpoint was not found."
  },
  "requestId": "..."
}
```

## Commands

```bash
make setup      # install gems, create .env, prepare DB
make dev        # run Rails server
make test       # run tests
make lint       # run RuboCop
make security   # run Brakeman
make check      # test + lint + security
make docker     # run with Docker Compose
```

## Docker

```bash
cp .env.example .env
docker compose up --build
```

## Production notes

- Replace SQLite with PostgreSQL for multi-instance production deployments.
- Set `SECRET_KEY_BASE` securely outside the repository.
- Set `RAILS_MASTER_KEY` securely if you add Rails credentials.
- Keep secrets out of `.env` in production; use your platform's secret manager.
- Keep feature code grouped under `app/modules`.
- Add authentication and authorization before exposing private APIs.
