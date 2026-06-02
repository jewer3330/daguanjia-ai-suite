#!/usr/bin/env bash
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
version="$(tr -d '[:space:]' < "$repo_root/VERSION")"
app_name="大管家 AI 群助手"
bundle_id="com.daguanjia.ai.client"
build_root="$repo_root/packages/macos"
app_path="$build_root/${app_name}.app"
contents="$app_path/Contents"
macos_dir="$contents/MacOS"
resources_dir="$contents/Resources"
dmg_path="$repo_root/packages/daguanjia-client-macos-${version}.dmg"

rm -rf "$build_root" "$dmg_path"
mkdir -p "$macos_dir" "$resources_dir/web" "$repo_root/packages"

clang \
  -fobjc-arc \
  -framework AppKit \
  -framework WebKit \
  "$repo_root/client/macos/DaguanjiaClient/main.m" \
  -o "$macos_dir/DaguanjiaClient"

cp -R "$repo_root/client/web/." "$resources_dir/web/"

cat > "$contents/Info.plist" <<EOF
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
  <key>CFBundleDevelopmentRegion</key>
  <string>zh_CN</string>
  <key>CFBundleDisplayName</key>
  <string>${app_name}</string>
  <key>CFBundleExecutable</key>
  <string>DaguanjiaClient</string>
  <key>CFBundleIdentifier</key>
  <string>${bundle_id}</string>
  <key>CFBundleInfoDictionaryVersion</key>
  <string>6.0</string>
  <key>CFBundleName</key>
  <string>${app_name}</string>
  <key>CFBundlePackageType</key>
  <string>APPL</string>
  <key>CFBundleShortVersionString</key>
  <string>${version}</string>
  <key>CFBundleVersion</key>
  <string>${version}</string>
  <key>LSMinimumSystemVersion</key>
  <string>12.0</string>
  <key>NSHighResolutionCapable</key>
  <true/>
  <key>NSAppTransportSecurity</key>
  <dict>
    <key>NSAllowsLocalNetworking</key>
    <true/>
  </dict>
</dict>
</plist>
EOF

cat > "$resources_dir/README.txt" <<EOF
大管家 AI 群助手 macOS 客户端

安装：把“大管家 AI 群助手.app”拖到 Applications。
启动：双击应用。默认加载内置页面；如需连接服务端，可设置环境变量 DAGUANJIA_CLIENT_URL。
版本：${version}
EOF

codesign --force --sign - "$app_path" >/dev/null 2>&1 || true

hdiutil create \
  -volname "$app_name" \
  -srcfolder "$app_path" \
  -ov \
  -format UDZO \
  "$dmg_path" >/dev/null

echo "$app_path"
echo "$dmg_path"
