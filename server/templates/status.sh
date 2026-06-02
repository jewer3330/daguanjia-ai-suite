#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

docker compose --profile bridge ps

if command -v curl >/dev/null 2>&1; then
  echo
  echo "Web demo:"
  curl -fsS -I http://127.0.0.1:8780/ | sed -n '1,5p' || true
  echo
  echo "AstrBot:"
  curl -fsS -I http://127.0.0.1:6185/ | sed -n '1,5p' || true
fi
