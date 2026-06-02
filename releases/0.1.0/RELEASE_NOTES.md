# 大管家 AI 群助手 0.1.0

发布日期：2026-06-02

## 发布内容

- 客户端包：Web/PWA、本机启动器、macOS DMG、Android debug APK。
- 服务端包：Docker Compose、AstrBot、Web 托管服务、可选 Codex bridge、运维脚本。
- AI 配置包：助手人设、模型策略、平台模板、知识库、客户配置采集表和配置向导。
- 总集成包：首次交付用的一键安装包。

## 安装包

- `artifacts/daguanjia-client-0.1.0.tar.gz`
- `artifacts/daguanjia-service-0.1.0.tar.gz`
- `artifacts/daguanjia-ai-config-0.1.0.tar.gz`
- `artifacts/daguanjia-ai-suite-0.1.0.tar.gz`
- `artifacts/daguanjia-client-macos-0.1.0.dmg`
- `artifacts/daguanjia-client-android-0.1.0-debug.apk`

## 已验收

- macOS DMG：可挂载、可复制安装、App 可启动，内置 Web 页面存在。
- Android APK：debug 签名有效，包名 `com.daguanjia.ai.client`，版本 `0.1.0`，内置 `assets/web/index.html`。
- 三包和总集成包：结构审计通过。

## 已知限制

- macOS DMG 当前为本机临时签名；外部分发需要 Apple Developer ID 签名和 notarization。
- Android 当前为 debug APK；正式商用分发需要 release keystore 签名。
- 没有连接 Android 真机/模拟器，未做真机启动测试。
- 服务端生产部署前必须修改 `DAGUANJIA_ADMIN_TOKEN` 和平台密钥。
