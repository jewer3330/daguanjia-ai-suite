# 兼容矩阵

## 已验收环境

- macOS 14/15: 本地脚本、客户端启动器、压缩包安装流程。
- Docker Compose v2: 服务端 compose 配置校验。
- Bash/zsh: 安装脚本入口。
- Python 3: AI 配置向导。

## 目标环境

- Linux x86_64/arm64 server: 推荐生产部署环境。
- macOS: 本地演示、开发、轻量部署。
- Windows: 推荐 WSL2 或后续独立桌面客户端。

## 客户端形态

- Web/PWA: V0.1 已交付。
- macOS DMG: V0.1 已生成并完成本机安装启动自测；正式外部分发需要 Developer ID 签名和 notarization。
- Android Debug APK: V0.1 已生成并通过包名、版本、签名和内置资源校验；正式商用分发需要 release keystore 签名。
- Windows/Linux 桌面安装器: V0.2 计划。
- iOS TestFlight: 需要客户或服务商 Apple 开发者账号。

## 服务依赖

- Docker Engine
- Docker Compose v2
- 可访问 Docker 镜像源
- 可用端口：6185、6199、8765、8780，均可在 `.env` 修改。

## 交付限制

- V0.1 不承诺私有云高可用。
- V0.1 不内置支付、退款裁决、监管行业建议。
- 语音、Live2D、私有模型属于可选能力，必须在客户现场单独验收。
