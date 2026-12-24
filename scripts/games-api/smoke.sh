#!/usr/bin/env bash
# Minimal smoke checks against a local or deployed games-api.
set -euo pipefail
BASE_URL="${BASE_URL:-http://localhost:8080}"
curl -fsS "$BASE_URL/healthz"
curl -fsS "$BASE_URL/v1/games"
