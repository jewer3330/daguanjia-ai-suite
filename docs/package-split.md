# 三包产品拆分

产品按客户实际购买、安装、运维的动作拆成三个包体。

## 客户端包

用途：给最终用户或客户运营人员打开界面。

Contains:

- Web/PWA 页面
- 本机启动器安装脚本
- client manifest
- 客户端安装说明

Future targets:

- macOS DMG / Windows EXE / Linux AppImage
- Android APK
- iOS TestFlight

客户端包不包含服务密钥、机器人 token、后台运行数据。

## 服务端包

用途：给交付工程师或技术负责人部署后台服务。

Contains:

- Docker Compose
- install/start/stop/logs/status/verify scripts
- service README
- web static hosting target
- optional bridge profile
- runtime directory layout

服务端包不包含客户人设、知识库、模型策略。它只负责“跑起来、看状态、看日志、能停启”。

## AI 配置包

用途：给客户运营负责人或交付人员配置助手行为。

Contains:

- assistant profile
- model policy
- platform config template
- interactive `configure-ai.sh`
- customer intake form
- knowledge files
- safety/handoff rules

密钥永远不进包，只提供模板。真实平台 token 写入客户现场 `.env` 或平台后台。

## 总集成包

总集成包面向第一次交付，里面包含三个包和顶层文档。后续客户只改话术、知识库、
模型或平台开关时，优先替换 AI 配置包，不重装服务端。

## 客户沟通版本

- 客户端包：客户打开看到的门面。
- 服务端包：后台机房和控制台。
- AI 配置包：岗位说明书、话术库、知识库和平台通讯录。
