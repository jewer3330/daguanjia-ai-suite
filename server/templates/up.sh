#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

profile="${1:-base}"

case "$profile" in
  base)
    docker compose up -d astrbot web-demo
    ;;
  bridge)
    docker compose --profile bridge up -d
    ;;
  *)
    echo "Usage: ./up.sh [base|bridge]" >&2
    exit 2
    ;;
esac
