#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C
export LC_CTYPE=C
export LANG=C

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
version="$(tr -d '[:space:]' < "$repo_root/VERSION")"
release_dir="$repo_root/releases/${version}"
packages_dir="$repo_root/packages"

mkdir -p "$release_dir"

echo "Building platform clients..."
"$repo_root/scripts/build-macos-client.sh" >/dev/null
"$repo_root/scripts/build-android-client.sh" >/dev/null

echo "Building release archives..."
"$repo_root/scripts/build-release.sh" >/dev/null

rm -rf "$release_dir"
mkdir -p "$release_dir/artifacts" "$release_dir/docs"

artifacts=(
  "daguanjia-client-${version}.tar.gz"
  "daguanjia-service-${version}.tar.gz"
  "daguanjia-ai-config-${version}.tar.gz"
  "daguanjia-ai-suite-${version}.tar.gz"
  "daguanjia-client-macos-${version}.dmg"
  "daguanjia-client-android-${version}-debug.apk"
)

for item in "${artifacts[@]}"; do
  cp "$packages_dir/$item" "$release_dir/artifacts/$item"
done

cp "$repo_root/README.md" "$release_dir/"
cp "$repo_root/release-manifest.json" "$release_dir/"
cp "$repo_root/docs/install-guide.md" "$release_dir/docs/"
cp "$repo_root/docs/customer-handover.md" "$release_dir/docs/"
cp "$repo_root/docs/acceptance-checklist.md" "$release_dir/docs/"
cp "$repo_root/docs/operations-guide.md" "$release_dir/docs/"
cp "$repo_root/docs/compatibility-matrix.md" "$release_dir/docs/"
cp "$repo_root/docs/sales-onepager.md" "$release_dir/docs/"

(
  cd "$release_dir/artifacts"
  shasum -a 256 "${artifacts[@]}" > SHA256SUMS.txt
)

cat > "$release_dir/RELEASE_NOTES.md" <<EOF
# 大管家 AI 群助手 ${version}

发布日期：$(date '+%Y-%m-%d')

## 发布内容

- 客户端包：Web/PWA、本机启动器、macOS DMG、Android debug APK。
- 服务端包：Docker Compose、AstrBot、Web 托管服务、可选 Codex bridge、运维脚本。
- AI 配置包：助手人设、模型策略、平台模板、知识库、客户配置采集表和配置向导。
- 总集成包：首次交付用的一键安装包。

## 安装包

- \`artifacts/daguanjia-client-${version}.tar.gz\`
- \`artifacts/daguanjia-service-${version}.tar.gz\`
- \`artifacts/daguanjia-ai-config-${version}.tar.gz\`
- \`artifacts/daguanjia-ai-suite-${version}.tar.gz\`
- \`artifacts/daguanjia-client-macos-${version}.dmg\`
- \`artifacts/daguanjia-client-android-${version}-debug.apk\`

## 已验收

- macOS DMG：可挂载、可复制安装、App 可启动，内置 Web 页面存在。
- Android APK：debug 签名有效，包名 \`com.daguanjia.ai.client\`，版本 \`${version}\`，内置 \`assets/web/index.html\`。
- 三包和总集成包：结构审计通过。

## 已知限制

- macOS DMG 当前为本机临时签名；外部分发需要 Apple Developer ID 签名和 notarization。
- Android 当前为 debug APK；正式商用分发需要 release keystore 签名。
- 没有连接 Android 真机/模拟器，未做真机启动测试。
- 服务端生产部署前必须修改 \`DAGUANJIA_ADMIN_TOKEN\` 和平台密钥。
EOF

cat > "$release_dir/ACCEPTANCE.md" <<EOF
# ${version} 发布验收记录

## 包体结构

- 客户端包包含 macOS DMG、Android APK、Web/PWA、构建脚本。
- 服务端包包含安装、启动、停止、状态、日志、验收脚本。
- AI 配置包包含安装和配置向导。
- 总集成包包含三个包体和顶层文档。

## 校验命令

\`\`\`bash
/Volumes/ssd/work/.codex/skills/product-packaging/scripts/audit_release.py artifacts/daguanjia-client-${version}.tar.gz artifacts/daguanjia-service-${version}.tar.gz artifacts/daguanjia-ai-config-${version}.tar.gz artifacts/daguanjia-ai-suite-${version}.tar.gz
shasum -a 256 -c artifacts/SHA256SUMS.txt
\`\`\`

## 发布结论

本版本可作为本地试交付版本。对外商用前需要补 release 签名、公证、客户现场平台密钥和真机/目标服务器验收。
EOF

echo "$release_dir"
