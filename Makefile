.PHONY: setup dev test routes lint security check docker docker-down

setup:
	bundle install
	cp -n .env.example .env || true
	bin/rails db:prepare

dev:
	bin/rails server -b 0.0.0.0 -p $${PORT:-3000}

routes:
	bin/rails routes

test:
	bin/rails test

lint:
	bundle exec rubocop

security:
	bundle exec brakeman -q

check: test lint security

docker:
	docker compose up --build

docker-down:
	docker compose down
