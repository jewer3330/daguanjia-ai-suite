#!/usr/bin/env bash
set -euo pipefail

usage() {
  cat <<'EOF'
Usage:
  scripts/create-deployment.sh CUSTOMER_ID [TARGET_DIR]

Creates a customer deployment directory with compose, env, config, knowledge,
logs, and data folders. It does not install secrets or start services.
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

customer_id="$1"
target_dir="${2:-/Volumes/ssd/servers/daguanjia-ai-suite-${customer_id}}"
repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
"$repo_root/server/install-service.sh" "$target_dir" >/dev/null
"$repo_root/client/install-client.sh" "$target_dir" >/dev/null
"$repo_root/ai-config/install-ai-config.sh" "$target_dir" >/dev/null

cat > "$target_dir/README.md" <<EOF
# 大管家部署目录：${customer_id}

1. 运行 \`./configure-ai.sh\` 填助手名称、业务类型、平台开关和语音设置。
2. 编辑 \`.env\` 填平台密钥、白名单和人工联系人。
3. 编辑 \`knowledge/*.md\` 放客户 FAQ、产品和售后政策。
4. 运行 \`./verify.sh\`。
5. 运行 \`./up.sh\` 启动基础服务。
6. 运行 \`./open-client.sh\` 打开客户端。
EOF

echo "$target_dir"
