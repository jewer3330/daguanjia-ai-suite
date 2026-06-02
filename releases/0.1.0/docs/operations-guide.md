# 运维手册

## 日常命令

在部署目录执行：

```bash
./status.sh
./logs.sh
./verify.sh
./up.sh
./down.sh
```

桥接自动化模式：

```bash
./up.sh bridge
./logs.sh bridge
```

## 备份

必须备份：

- `.env`
- `config/`
- `knowledge/`
- `data/`
- `data/bridge/codex_qq_bridge.token`

可以不备份：

- `logs/`
- `workspace/`
- `web/`

示例：

```bash
stamp="$(date '+%Y%m%d%H%M%S')"
tar -czf "daguanjia-backup-${stamp}.tar.gz" .env config knowledge data
```

## 恢复

```bash
./down.sh
tar -xzf daguanjia-backup-YYYYMMDDHHMMSS.tar.gz
./verify.sh
./up.sh
```

## 更新

只更新 AI 话术、知识库、模型或平台开关：

```bash
tar -xzf daguanjia-ai-config-0.1.0.tar.gz
./daguanjia-ai-config-0.1.0/install-ai-config.sh ./deployment
cd ./deployment
./configure-ai.sh
./verify.sh
```

只更新客户端：

```bash
tar -xzf daguanjia-client-0.1.0.tar.gz
./daguanjia-client-0.1.0/install-client.sh ./deployment
```

更新服务端前先备份，再执行服务端安装脚本覆盖模板文件。

## 卸载

停止服务：

```bash
./down.sh
```

删除部署目录前，先确认已经备份 `.env`、`config/`、`knowledge/` 和 `data/`。

本机客户端默认安装在 `~/.daguanjia-client`，可以直接删除；macOS 启动器在
`~/Applications/大管家客户端.command`。

## 故障支持包

反馈问题时请提供：

- `VERSION`
- `service-manifest.json`
- `client/client-manifest.json`
- `config/assistant-profile.json`
- `config/model-policy.json`
- `config/platforms.json`
- `docker compose ps`
- `./logs.sh <service>` 的最近 120 行

不要发送 `.env`、token、完整 `data/` 目录或用户隐私聊天记录。
