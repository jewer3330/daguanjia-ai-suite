# 大管家服务端包

服务端包是产品的后台运行包，面向交付工程师或客户的技术负责人。
它解决“服务跑在哪里、端口怎么开、日志怎么看、怎么停启”的问题。

## 它是什么

- `AstrBot`: IM 机器人运行底座，负责 QQ 等平台接入。
- `web-demo`: 托管客户端包的 Web/PWA 页面。
- `bridge`: 可选自动化桥接服务，用于把 IM 消息交给本机 Codex 执行。
- `data/`: 客户运行数据、AstrBot 数据、桥接 token。
- `logs/`: 服务日志和自动化执行记录。
- `workspace/`: 自动化执行时的客户工作目录。
- `up.sh/down.sh/status.sh/logs.sh/verify.sh`: 运维入口。

## 它不是什么

服务端包不放客户知识库、人设、模型策略，也不放真实平台密钥。那些属于
AI 配置包和客户现场 `.env`。

## 安装

```bash
./install-service.sh ./deployment
cd ./deployment
./verify-service.sh
./up.sh
```

启用桥接服务：

```bash
./up.sh bridge
```

## 交付口径

给客户解释时可以说：服务端包相当于“大管家的机房和控制台”；客户端包是
“客户打开看的界面”；AI 配置包是“这个大管家怎么说话、懂什么业务、接哪些平台”。
