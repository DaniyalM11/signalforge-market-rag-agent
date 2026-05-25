.PHONY: up down logs ps install test lint fmt

# ── Docker ────────────────────────────────────────────────────────────────────

up:
	docker compose up -d

down:
	docker compose down -v

logs:
	docker compose logs -f

ps:
	docker compose ps

# ── Python ────────────────────────────────────────────────────────────────────

install:
	uv sync

test:
	uv run pytest -v

lint:
	uv run ruff check .
	uv run mypy app

fmt:
	uv run ruff format .
