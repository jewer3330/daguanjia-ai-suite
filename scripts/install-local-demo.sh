#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
target_dir="${1:-/Volumes/ssd/servers/daguanjia-ai-suite-demo}"

"$repo_root/scripts/create-deployment.sh" demo "$target_dir" >/dev/null
cp "$target_dir/.env.example" "$target_dir/.env"
"$repo_root/scripts/smoke-test.sh" "$target_dir"

echo "Local demo deployment created: $target_dir"
echo "Next: edit $target_dir/.env and run docker compose up -d from that directory."
