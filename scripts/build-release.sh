#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
export LC_CTYPE=C
export LANG=C

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
version="$(tr -d '[:space:]' < "$repo_root/VERSION")"
release_root="$repo_root/packages/release"
packages_dir="$repo_root/packages"

client_stage="$release_root/daguanjia-client-${version}"
server_stage="$release_root/daguanjia-service-${version}"
ai_stage="$release_root/daguanjia-ai-config-${version}"
bundle_stage="$release_root/daguanjia-ai-suite-${version}"

client_bundle="$packages_dir/daguanjia-client-${version}.tar.gz"
server_bundle="$packages_dir/daguanjia-service-${version}.tar.gz"
ai_bundle="$packages_dir/daguanjia-ai-config-${version}.tar.gz"
combined_bundle="$packages_dir/daguanjia-ai-suite-${version}.tar.gz"
macos_dmg="$packages_dir/daguanjia-client-macos-${version}.dmg"
android_apk="$packages_dir/daguanjia-client-android-${version}-debug.apk"

rm -rf "$release_root"
mkdir -p "$client_stage" "$server_stage" "$ai_stage" "$bundle_stage" "$packages_dir"

copy_common_docs() {
  local target="$1"
  mkdir -p "$target/docs"
  cp "$repo_root/docs/install-guide.md" "$target/docs/"
  cp "$repo_root/docs/customer-handover.md" "$target/docs/"
  cp "$repo_root/docs/package-split.md" "$target/docs/"
  cp "$repo_root/docs/operations-guide.md" "$target/docs/"
  cp "$repo_root/docs/compatibility-matrix.md" "$target/docs/"
}

# Client package
cp -R "$repo_root/client/." "$client_stage/"
cp "$repo_root/VERSION" "$client_stage/VERSION"
copy_common_docs "$client_stage"
mkdir -p "$client_stage/scripts"
cp "$repo_root/scripts/build-macos-client.sh" "$client_stage/scripts/"
cp "$repo_root/scripts/build-android-client.sh" "$client_stage/scripts/"
if [[ -f "$macos_dmg" ]]; then
  mkdir -p "$client_stage/installers"
  cp "$macos_dmg" "$client_stage/installers/"
fi
if [[ -f "$android_apk" ]]; then
  mkdir -p "$client_stage/installers"
  cp "$android_apk" "$client_stage/installers/"
fi
chmod +x "$client_stage/install-client.sh" "$client_stage/install-local-client.sh"
chmod +x "$client_stage/scripts/"*.sh
cat > "$client_stage/CHECKSUMS.txt" <<EOF
PACKAGE daguanjia-client
VERSION $version
BUILD_TIME $(date -u '+%Y-%m-%dT%H:%M:%SZ')
EOF

# Service package
cp -R "$repo_root/server/." "$server_stage/"
cp "$repo_root/VERSION" "$server_stage/VERSION"
copy_common_docs "$server_stage"
chmod +x "$server_stage/install-service.sh" "$server_stage/templates/"*.sh
cat > "$server_stage/CHECKSUMS.txt" <<EOF
PACKAGE daguanjia-service
VERSION $version
BUILD_TIME $(date -u '+%Y-%m-%dT%H:%M:%SZ')
EOF

# AI config package
cp -R "$repo_root/ai-config/." "$ai_stage/"
cp "$repo_root/VERSION" "$ai_stage/VERSION"
copy_common_docs "$ai_stage"
chmod +x "$ai_stage/install-ai-config.sh"
cat > "$ai_stage/CHECKSUMS.txt" <<EOF
PACKAGE daguanjia-ai-config
VERSION $version
BUILD_TIME $(date -u '+%Y-%m-%dT%H:%M:%SZ')
EOF

# Combined operator bundle
cp "$repo_root/README.md" "$bundle_stage/README.md"
cp "$repo_root/VERSION" "$bundle_stage/VERSION"
cp "$repo_root/release-manifest.json" "$bundle_stage/release-manifest.json"
cp -R "$client_stage" "$bundle_stage/client"
cp -R "$server_stage" "$bundle_stage/server"
cp -R "$ai_stage" "$bundle_stage/ai-config"
mkdir -p "$bundle_stage/docs" "$bundle_stage/scripts"
cp "$repo_root/docs/"*.md "$bundle_stage/docs/"
cp "$repo_root/scripts/create-deployment.sh" "$bundle_stage/scripts/"
cp "$repo_root/scripts/smoke-test.sh" "$bundle_stage/scripts/"
cp "$repo_root/scripts/package-customer.sh" "$bundle_stage/scripts/"
cp "$repo_root/scripts/build-macos-client.sh" "$bundle_stage/scripts/"
cp "$repo_root/scripts/build-android-client.sh" "$bundle_stage/scripts/"
chmod +x "$bundle_stage/scripts/"*.sh

cat > "$bundle_stage/install.sh" <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
target_dir="${1:-./deployment}"

"$ROOT/server/install-service.sh" "$target_dir"
"$ROOT/client/install-client.sh" "$target_dir"
"$ROOT/ai-config/install-ai-config.sh" "$target_dir"
"$target_dir/verify-service.sh"
"$target_dir/verify.sh"

echo "Installed combined deployment into: $target_dir"
echo "Next: cd $target_dir && ./configure-ai.sh && ./up.sh && ./open-client.sh"
EOF
chmod +x "$bundle_stage/install.sh"

cat > "$bundle_stage/QUICKSTART.md" <<EOF
# Quickstart

## Three Package Install

\`\`\`bash
tar -xzf daguanjia-service-${version}.tar.gz
tar -xzf daguanjia-client-${version}.tar.gz
tar -xzf daguanjia-ai-config-${version}.tar.gz

./daguanjia-service-${version}/install-service.sh ./deployment
./daguanjia-client-${version}/install-client.sh ./deployment
./daguanjia-ai-config-${version}/install-ai-config.sh ./deployment

cd deployment
./configure-ai.sh
./verify.sh
./up.sh
./open-client.sh
\`\`\`

## Combined Install

\`\`\`bash
tar -xzf daguanjia-ai-suite-${version}.tar.gz
cd daguanjia-ai-suite-${version}
./install.sh ./deployment
cd deployment
./configure-ai.sh
./up.sh
./open-client.sh
\`\`\`

## Local Client Only

\`\`\`bash
tar -xzf daguanjia-client-${version}.tar.gz
cd daguanjia-client-${version}
./install-local-client.sh
~/.daguanjia-client/bin/daguanjia-client
\`\`\`

## macOS DMG

\`\`\`bash
scripts/build-macos-client.sh
open packages/daguanjia-client-macos-${version}.dmg
\`\`\`

## Android Debug APK

\`\`\`bash
scripts/build-android-client.sh
\`\`\`

产物：\`packages/daguanjia-client-android-${version}-debug.apk\`。正式商用分发需要替换为 release 签名 APK。
EOF

cat > "$bundle_stage/PRODUCT-README.md" <<EOF
# 大管家 AI 群助手交付包

## 先看这个

- 买家/老板：看 \`docs/sales-onepager.md\` 和 \`docs/customer-handover.md\`。
- 安装人员：看 \`docs/install-guide.md\`。
- 运营人员：运行 \`deployment/configure-ai.sh\`，维护 \`knowledge/\`。
- 售后人员：看 \`docs/operations-guide.md\` 和 \`docs/acceptance-checklist.md\`。

## 三个包是什么

- 客户端包：打开界面的入口。
- 服务端包：后台服务和运维脚本。
- AI 配置包：人设、模型、平台开关、知识库和转人工规则。

首次安装可以直接用本总集成包；后续更新话术或知识库时优先只换 AI 配置包。
EOF

cat > "$bundle_stage/CHECKSUMS.txt" <<EOF
PACKAGE daguanjia-ai-suite
VERSION $version
BUILD_TIME $(date -u '+%Y-%m-%dT%H:%M:%SZ')
COMPONENTS daguanjia-client daguanjia-service daguanjia-ai-config
EOF

tar -czf "$client_bundle" -C "$release_root" "daguanjia-client-${version}"
tar -czf "$server_bundle" -C "$release_root" "daguanjia-service-${version}"
tar -czf "$ai_bundle" -C "$release_root" "daguanjia-ai-config-${version}"
tar -czf "$combined_bundle" -C "$release_root" "daguanjia-ai-suite-${version}"

printf '%s\n%s\n%s\n%s\n' "$client_bundle" "$server_bundle" "$ai_bundle" "$combined_bundle"
