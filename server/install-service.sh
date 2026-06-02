#!/usr/bin/env bash
set -euo pipefail

source_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${1:-./deployment}"

mkdir -p \
  "$target_dir/app" \
  "$target_dir/config" \
  "$target_dir/data/astrbot" \
  "$target_dir/data/bridge" \
  "$target_dir/knowledge" \
  "$target_dir/logs" \
  "$target_dir/web" \
  "$target_dir/workspace"

cp "$source_dir/docker-compose.yml" "$target_dir/docker-compose.yml"
cp "$source_dir/customer.env.example" "$target_dir/.env.example"
cp "$source_dir/VERSION" "$target_dir/VERSION"
cp "$source_dir/service-manifest.json" "$target_dir/service-manifest.json"
cp "$source_dir/templates/"*.sh "$target_dir/"
chmod +x "$target_dir"/*.sh

cat > "$target_dir/verify-service.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$ROOT"

fail() {
  echo "verify-service: $*" >&2
  exit 1
}

[[ -f docker-compose.yml ]] || fail "missing docker-compose.yml"
[[ -f .env.example ]] || fail "missing .env.example"
[[ -f .env ]] || fail "missing .env"
[[ -f service-manifest.json ]] || fail "missing service-manifest.json"
[[ -f app/codex_qq_bridge.mjs ]] || fail "missing bridge app"
[[ -d data/astrbot ]] || fail "missing data/astrbot"
[[ -d data/bridge ]] || fail "missing data/bridge"
[[ -d logs ]] || fail "missing logs"
[[ -d workspace ]] || fail "missing workspace"
[[ -f data/bridge/codex_qq_bridge.token ]] || fail "missing bridge token"

docker compose config >/dev/null

echo "verify-service: ok"
EOF
chmod +x "$target_dir/verify-service.sh"

if [[ -f "$source_dir/app/codex_qq_bridge.mjs" ]]; then
  cp "$source_dir/app/codex_qq_bridge.mjs" "$target_dir/app/codex_qq_bridge.mjs"
fi

if [[ ! -f "$target_dir/data/bridge/codex_qq_bridge.token" ]]; then
  umask 077
  if command -v openssl >/dev/null 2>&1; then
    openssl rand -hex 32 > "$target_dir/data/bridge/codex_qq_bridge.token"
  else
    python3 - <<'PY' > "$target_dir/data/bridge/codex_qq_bridge.token"
import secrets
print(secrets.token_hex(32))
PY
  fi
fi

if [[ ! -f "$target_dir/.env" ]]; then
  cp "$target_dir/.env.example" "$target_dir/.env"
fi

cat > "$target_dir/README.md" <<'EOF'
# 大管家部署目录

推荐顺序：

1. 安装服务端包，生成后台运行目录。
2. 安装客户端包，生成可打开的 Web/PWA 入口。
3. 安装 AI 配置包，生成业务配置和知识库。
4. 编辑 `.env` 和 `config/platforms.json`。
5. 运行 `./verify.sh`。
6. 运行 `./up.sh`。

常用命令：

- `./open-client.sh`: 打开客户端。
- `./up.sh`: 启动基础服务。
- `./up.sh bridge`: 启动基础服务和自动化桥接。
- `./status.sh`: 查看状态。
- `./logs.sh`: 查看日志。
EOF

echo "Service installed into: $target_dir"
