#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  scripts/package-customer.sh DEPLOYMENT_DIR [OUTPUT_DIR]

Creates a tar.gz bundle excluding data, logs, and secrets.
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

if [[ $# -lt 1 ]]; then
  usage >&2
  exit 2
fi

deployment_dir="$(cd "$1" && pwd)"
output_dir="${2:-/Volumes/ssd/work/daguanjia-ai-suite/packages}"
mkdir -p "$output_dir"

name="$(basename "$deployment_dir")"
stamp="$(date '+%Y%m%d%H%M%S')"
bundle="$output_dir/${name}-${stamp}.tar.gz"

tar \
  --exclude='./data' \
  --exclude='./logs' \
  --exclude='./.env' \
  --exclude='./workspace' \
  -czf "$bundle" \
  -C "$deployment_dir" \
  .

echo "$bundle"
