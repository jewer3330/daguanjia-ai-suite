#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

fail() {
  echo "verify: $*" >&2
  exit 1
}

[[ -f docker-compose.yml ]] || fail "missing docker-compose.yml"
[[ -f .env.example ]] || fail "missing .env.example"
[[ -f config/assistant-profile.json ]] || fail "missing assistant profile"
[[ -f config/model-policy.json ]] || fail "missing model policy"
[[ -f config/platforms.example.json ]] || fail "missing platform template"
[[ -d knowledge ]] || fail "missing knowledge directory"
[[ -d data ]] || fail "missing data directory"
[[ -d logs ]] || fail "missing logs directory"
[[ -d web ]] || fail "missing web directory"
[[ -f client/client-manifest.json ]] || fail "missing client manifest"
[[ -x open-client.sh ]] || fail "missing client launcher"
[[ -f VERSION ]] || fail "missing VERSION"
[[ -f service-manifest.json ]] || fail "missing service-manifest.json"
[[ -x verify-service.sh ]] || fail "missing service verifier"

docker compose config >/dev/null

if [[ -f .env ]]; then
  if grep -q 'DAGUANJIA_ADMIN_TOKEN=change-me' .env; then
    echo "verify: warning: DAGUANJIA_ADMIN_TOKEN still uses default value" >&2
  fi
fi

echo "verify: ok"
