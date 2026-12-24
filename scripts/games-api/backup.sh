#!/usr/bin/env bash
# Nightly Postgres backup helper for games-api; pipe to encrypted/off-box storage.
set -euo pipefail
STAMP="$(date -u +%Y%m%dT%H%M%SZ)"
BACKUP_DIR="${BACKUP_DIR:-./backups}"
COMPOSE_FILE="${COMPOSE_FILE:-../docker/infra/docker/games-api/compose.yml}"
mkdir -p "$BACKUP_DIR"
docker compose -f "$COMPOSE_FILE" exec -T postgres pg_dump -U games games \
  | gzip > "$BACKUP_DIR/games-api-$STAMP.sql.gz"
