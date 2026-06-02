# 客户交付说明

## 交付文件

- 客户端包：Web/PWA 页面、本机启动器、客户端安装脚本。
- 服务端包：Docker Compose、服务脚本、运行目录结构。
- AI 配置包：人设、模型策略、平台模板、知识库、配置向导。
- 总集成包：首次交付一键安装包。
- 文档：安装指南、运维手册、兼容矩阵、验收清单。

## 客户负责

- provide accurate FAQ and policy content
- review answers before production use
- configure official platform credentials
- keep secrets private
- review sensitive handoff cases manually
- provide a named operator for escalation

## 交付方负责

- install and verify the package
- configure initial assistant persona and FAQ
- run acceptance test
- provide basic usage instructions
- handle agreed tuning period
- document installed version, ports, and backup location

## 默认不包含

- payment processing
- guaranteed personal-account automation
- legal, medical, financial, or regulated advice
- fully automatic refunds or dispute handling
- public cloud hosting fees

## Recommended Handover Message

部署已完成。你可以通过 `./open-client.sh` 打开客户端，通过 `./status.sh`
查看服务状态，通过 `./logs.sh` 查看日志，通过 `./configure-ai.sh` 修改助手基础配置，
通过编辑 `knowledge/` 里的文档更新常见问题。复杂售后、退款、投诉和敏感问题默认转人工处理。

## Support Boundary

客户反馈问题时，请提供版本号、服务状态、最近日志和复现步骤。不要发送 `.env`、
token、完整用户聊天记录或客户隐私数据。
