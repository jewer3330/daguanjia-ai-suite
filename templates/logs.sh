#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

service="${1:-}"
if [[ -n "$service" ]]; then
  docker compose --profile bridge logs -f --tail=120 "$service"
else
  docker compose --profile bridge logs -f --tail=120
fi
