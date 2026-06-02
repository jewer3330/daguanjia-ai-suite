# 0.1.0 发布验收记录

## 包体结构

- 客户端包包含 macOS DMG、Android APK、Web/PWA、构建脚本。
- 服务端包包含安装、启动、停止、状态、日志、验收脚本。
- AI 配置包包含安装和配置向导。
- 总集成包包含三个包体和顶层文档。

## 校验命令

```bash
/Volumes/ssd/work/.codex/skills/product-packaging/scripts/audit_release.py artifacts/daguanjia-client-0.1.0.tar.gz artifacts/daguanjia-service-0.1.0.tar.gz artifacts/daguanjia-ai-config-0.1.0.tar.gz artifacts/daguanjia-ai-suite-0.1.0.tar.gz
shasum -a 256 -c artifacts/SHA256SUMS.txt
```

## 发布结论

本版本可作为本地试交付版本。对外商用前需要补 release 签名、公证、客户现场平台密钥和真机/目标服务器验收。
