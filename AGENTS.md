# AGENTS.md

Guidance for Codex or other code agents working in this repository.

## Architecture

This is a Rails API-only modular monolith. Keep one deployable Rails app and organize business capabilities under `app/modules`.

Current flow:

```txt
route -> controller -> service -> repository/model
```

Example module:

```txt
app/modules/users/users_controller.rb
app/modules/users/service.rb
app/modules/users/repository.rb
app/modules/users/user.rb
app/modules/users/serializer.rb
```

## Rules

- Keep controllers thin.
- Put business logic in service objects.
- Keep persistence access behind repository classes.
- Use `Common::APIResponse` for consistent JSON responses.
- Use `Common::AppError` for expected domain/application errors.
- Do not leak stack traces or internal errors to API clients.
- Add integration tests for every public route.
- Prefer boring Rails conventions over premature abstraction.

## Before finishing a task

Run:

```bash
bin/rails test
bundle exec rubocop
bundle exec brakeman -q
```
