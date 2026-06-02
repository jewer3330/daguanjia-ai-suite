#!/usr/bin/env bash
set -euo pipefail

source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
install_root="${1:-$HOME/.daguanjia-client}"
client_url="${2:-http://127.0.0.1:8780/}"

mkdir -p "$install_root/web" "$install_root/bin"
install_root="$(cd "$install_root" && pwd)"
cp -R "$source_dir/web/." "$install_root/web/"
cp "$source_dir/client-manifest.json" "$install_root/client-manifest.json"

cat > "$install_root/bin/daguanjia-client" <<EOF
#!/usr/bin/env bash
set -euo pipefail

url="\${DAGUANJIA_CLIENT_URL:-$client_url}"
if [[ "\${1:-}" == "--file" ]]; then
  url="file://$install_root/web/index.html"
fi

case "\$(uname -s)" in
  Darwin)
    open "\$url"
    ;;
  Linux)
    if command -v xdg-open >/dev/null 2>&1; then
      xdg-open "\$url"
    else
      echo "\$url"
    fi
    ;;
  MINGW*|MSYS*|CYGWIN*)
    start "\$url"
    ;;
  *)
    echo "\$url"
    ;;
esac
EOF
chmod +x "$install_root/bin/daguanjia-client"

case "$(uname -s)" in
  Darwin)
    apps_dir="$HOME/Applications"
    mkdir -p "$apps_dir"
    cat > "$apps_dir/大管家客户端.command" <<EOF
#!/usr/bin/env bash
"$install_root/bin/daguanjia-client"
EOF
    chmod +x "$apps_dir/大管家客户端.command"
    echo "Created launcher: $apps_dir/大管家客户端.command"
    ;;
  Linux)
    desktop_dir="$HOME/.local/share/applications"
    mkdir -p "$desktop_dir"
    cat > "$desktop_dir/daguanjia-client.desktop" <<EOF
[Desktop Entry]
Type=Application
Name=大管家客户端
Exec=$install_root/bin/daguanjia-client
Terminal=false
Categories=Office;Utility;
EOF
    echo "Created launcher: $desktop_dir/daguanjia-client.desktop"
    ;;
  MINGW*|MSYS*|CYGWIN*)
    cat > "$install_root/大管家客户端.bat" <<EOF
@echo off
start $client_url
EOF
    echo "Created launcher: $install_root/大管家客户端.bat"
    ;;
esac

echo "Client installed locally into: $install_root"
echo "Run: $install_root/bin/daguanjia-client"
