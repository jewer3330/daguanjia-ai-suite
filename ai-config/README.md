# 大管家 AI 配置包

AI 配置包决定“大管家是谁、怎么说话、懂哪些业务、接哪些平台、什么时候转人工”。
它面向客户运营负责人和交付人员，不要求客户理解服务端实现。

它独立于服务端包，所以后续更新人设、知识库、模型策略、平台开关，不需要替换后台服务。

## 包内包含

- `assistant-profile.json`: 助手名称、业务类型、语气、任务范围、转人工规则。
- `model-policy.json`: 文本模型、语音、检索、安全策略。
- `platforms.example.json`: QQ、Web、Telegram、企业微信等平台模板。
- `forms/customer-intake.md`: 客户信息采集表。
- `configure-ai.sh`: 交互式配置向导。
- `knowledge/`: FAQ、产品、售后政策等知识库文件。

## 安装和配置

```bash
./install-ai-config.sh ./deployment
cd ./deployment
./configure-ai.sh
./verify.sh
```

如果只是替换知识库，可以直接更新 `knowledge/*.md`，再重启服务或触发重新加载。

## 交付口径

给客户解释时可以说：AI 配置包相当于“大管家的岗位说明书、话术库和平台通讯录”。

## 密钥

This package includes templates only. Real platform keys, tokens, and private
voice samples must be installed separately and must not be committed.
