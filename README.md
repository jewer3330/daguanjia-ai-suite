# DaGuanJia AI Suite

DaGuanJia AI Suite is a deployable AI community assistant package for small
teams, creators, shops, course groups, and private communities.

The first sellable package focuses on:

- FAQ and knowledge-base replies
- group announcements and daily summaries
- private or group chat intake
- character-style replies
- optional voice replies
- optional Live2D/web avatar display
- operator handoff for sensitive or uncertain cases

This repository is the product packaging layer. Runtime state belongs under a
service directory such as `/Volumes/ssd/servers/daguanjia-ai-suite`, while this
repository keeps source, templates, scripts, docs, and delivery artifacts.

## Product Editions

### Starter

- One IM platform
- FAQ knowledge base
- text replies
- basic operator handoff
- install and acceptance checklist

Target price: 199-399 CNY.

### Standard

- One or two IM platforms
- custom role/persona
- FAQ plus documents
- announcements and daily summaries
- voice reply option
- basic usage report

Target price: 699-999 CNY plus monthly maintenance.

### Pro

- multi-platform deployment
- workflow integrations
- private TTS voice
- Live2D/web avatar page
- order or spreadsheet integration
- stricter audit and compliance rules

Target price: 1999 CNY and up.

## Product Package Shape

The package is intentionally split into three bodies:

- `client/`: customer-facing Web/PWA client, local launcher, and future desktop/mobile shell.
- `server/`: backend service stack, Docker Compose, runtime folders, and operations scripts.
- `ai-config/`: assistant persona, model policy, platform templates, intake form, and knowledge.

Supporting folders:

- `deploy/`, `config/`, `templates/`: shared source templates
- `docs/`: sales, operations, onboarding, and acceptance documents
- `packages/`: generated delivery bundles

## Build A Release Package

```bash
scripts/build-release.sh
```

Outputs:

- `packages/daguanjia-client-<version>.tar.gz`
- `packages/daguanjia-service-<version>.tar.gz`
- `packages/daguanjia-ai-config-<version>.tar.gz`
- `packages/daguanjia-ai-suite-<version>.tar.gz`

## Publish A Versioned Release

```bash
scripts/publish-release.sh
```

Outputs a versioned release directory under `releases/<version>/` with
artifacts, checksums, release notes, docs, and acceptance notes.

## Install From Release Package

```bash
tar -xzf daguanjia-ai-suite-0.1.0.tar.gz
cd daguanjia-ai-suite-0.1.0
./install.sh ./deployment
cd deployment
./configure-ai.sh
./up.sh
./open-client.sh
./status.sh
```

For client-only install:

```bash
tar -xzf daguanjia-client-0.1.0.tar.gz
cd daguanjia-client-0.1.0
./install-local-client.sh
~/.daguanjia-client/bin/daguanjia-client
```

See `docs/install-guide.md` and `docs/customer-handover.md` for delivery use.

## Current Priority

1. Package the existing QQ/AstrBot/voice pipeline into a repeatable install.
2. Keep WeChat, Telegram, web chat, and Discord as planned adapters.
3. Build one strong demo for course/community operators.
4. Use buyer discovery to find first paid installs before overbuilding.

## Non-Goals For V1

- no mass-spam outreach
- no handling payments inside chat
- no medical/legal/financial advice automation
- no impersonation of a real person without permission
- no fully autonomous moderation bans without operator review
