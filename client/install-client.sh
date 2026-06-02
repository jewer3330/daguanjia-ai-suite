#!/usr/bin/env bash
set -euo pipefail

source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${1:-./deployment}"

mkdir -p "$target_dir/web" "$target_dir/client" "$target_dir/client/bin" "$target_dir/client/launchers"
cp "$source_dir/client-manifest.json" "$target_dir/client/client-manifest.json"
cp -R "$source_dir/web/." "$target_dir/web/"
cp -R "$source_dir/launchers/." "$target_dir/client/launchers/" 2>/dev/null || true

cat > "$target_dir/client/bin/open-client.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
url="${DAGUANJIA_CLIENT_URL:-http://127.0.0.1:8780/}"

if [[ "${1:-}" == "--file" ]]; then
  url="file://$ROOT/web/index.html"
fi

case "$(uname -s)" in
  Darwin)
    open "$url"
    ;;
  Linux)
    if command -v xdg-open >/dev/null 2>&1; then
      xdg-open "$url"
    else
      echo "$url"
    fi
    ;;
  MINGW*|MSYS*|CYGWIN*)
    start "$url"
    ;;
  *)
    echo "$url"
    ;;
esac
EOF
chmod +x "$target_dir/client/bin/open-client.sh"

cat > "$target_dir/open-client.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
exec "$ROOT/client/bin/open-client.sh" "$@"
EOF
chmod +x "$target_dir/open-client.sh"

echo "Client installed into: $target_dir"
