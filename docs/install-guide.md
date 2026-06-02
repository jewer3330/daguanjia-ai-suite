# 安装指南

本指南面向交付人员和客户技术负责人。大管家交付物分为客户端包、服务端包、
AI 配置包，也提供一个总集成包方便首次安装。

## 环境要求

- Linux, macOS, or Windows with WSL2
- Docker Engine
- Docker Compose v2
- 2 GB free disk for base install
- Additional storage for logs, attachments, and models

## 推荐首次安装

```bash
tar -xzf daguanjia-ai-suite-0.1.0.tar.gz
cd daguanjia-ai-suite-0.1.0
./install.sh ./deployment
cd deployment
./configure-ai.sh
./verify.sh
./up.sh
./open-client.sh
./status.sh
```

## 三包独立安装

适合客户已有服务端、只更新客户端，或只更新 AI 配置时使用。

```bash
tar -xzf daguanjia-service-0.1.0.tar.gz
tar -xzf daguanjia-client-0.1.0.tar.gz
tar -xzf daguanjia-ai-config-0.1.0.tar.gz

./daguanjia-service-0.1.0/install-service.sh ./deployment
./daguanjia-client-0.1.0/install-client.sh ./deployment
./daguanjia-ai-config-0.1.0/install-ai-config.sh ./deployment

cd deployment
./configure-ai.sh
./verify.sh
./up.sh
./open-client.sh
```

## 客户端单独安装

如果客户只需要在本机放一个入口：

```bash
tar -xzf daguanjia-client-0.1.0.tar.gz
cd daguanjia-client-0.1.0
./install-local-client.sh
~/.daguanjia-client/bin/daguanjia-client
```

## 配置

优先运行配置向导：

```bash
./configure-ai.sh
```

需要人工复核的文件：

- `.env`: 平台密钥、端口、客户联系人。
- `config/assistant-profile.json`: 助手人设、业务类型、转人工规则。
- `config/model-policy.json`: 模型、语音、知识检索、安全策略。
- `config/platforms.json`: 各平台开关和白名单。
- `knowledge/*.md`: FAQ、产品、售后政策。

Do not share `.env`, `data/`, `logs/`, or `data/bridge/codex_qq_bridge.token`.

## Start Modes

Base mode:

```bash
./up.sh
```

Advanced bridge mode:

```bash
./up.sh bridge
```

Bridge mode is for deployments that also include the automation bridge and a
configured execution environment.

## Stop

```bash
./down.sh
```

## Logs

```bash
./logs.sh
./logs.sh astrbot
./logs.sh web-demo
```

## Verify

```bash
./verify.sh
```

`verify.sh` checks files and Docker Compose syntax. It also warns if the admin
token still uses the default value.
