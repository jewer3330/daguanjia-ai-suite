#!/usr/bin/env bash
set -euo pipefail

target_dir="${1:-/Volumes/ssd/servers/daguanjia-ai-suite-demo}"

if [[ ! -d "$target_dir" ]]; then
  echo "smoke-test: target directory not found: $target_dir" >&2
  exit 1
fi

cd "$target_dir"

test -f docker-compose.yml
test -f .env.example
test -f config/assistant-profile.json
test -f release-manifest.json
test -f VERSION
test -f client/client-manifest.json
test -f config/model-policy.json
test -f config/platforms.json
test -f config/platforms.example.json
test -d knowledge
test -d data
test -d logs
test -d web
test -x open-client.sh
test -x configure-ai.sh
test -x verify-service.sh

docker compose config >/dev/null

echo "smoke-test: ok"
