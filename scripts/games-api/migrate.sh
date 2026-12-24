#!/usr/bin/env bash
# Apply SQL migrations to the games-api Postgres container.
set -euo pipefail
COMPOSE_FILE="${COMPOSE_FILE:-../docker/infra/docker/games-api/compose.yml}"
MIGRATIONS_DIR="${MIGRATIONS_DIR:-../games-api/migrations}"
for f in "$MIGRATIONS_DIR"/*.sql; do
  [ -f "$f" ] || continue
  docker compose -f "$COMPOSE_FILE" exec -T postgres psql -U games -d games < "$f"
done
