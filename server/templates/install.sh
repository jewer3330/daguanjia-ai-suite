#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

if ! command -v docker >/dev/null 2>&1; then
  echo "install: docker is required" >&2
  exit 1
fi

if ! docker compose version >/dev/null 2>&1; then
  echo "install: docker compose v2 is required" >&2
  exit 1
fi

if [[ ! -f .env ]]; then
  cp .env.example .env
  echo "install: created .env from .env.example"
  echo "install: edit .env before production use"
fi

mkdir -p data/astrbot data/bridge logs knowledge web workspace config app

if [[ ! -f data/bridge/codex_qq_bridge.token ]]; then
  umask 077
  if command -v openssl >/dev/null 2>&1; then
    openssl rand -hex 32 > data/bridge/codex_qq_bridge.token
  else
    python3 - <<'PY' > data/bridge/codex_qq_bridge.token
import secrets
print(secrets.token_hex(32))
PY
  fi
fi

docker compose config >/dev/null

echo "install: ok"
echo "Next:"
echo "  ./up.sh"
echo "  ./status.sh"
