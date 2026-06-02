# Multi-Platform Plan

The product should support multiple channels without coupling business logic to
one chat platform. The first version packages the known QQ/AstrBot route, then
adds adapters by customer demand.

## Platform Matrix

| Platform | V1 Status | Use Case | Notes |
| --- | --- | --- | --- |
| QQ official / AstrBot | Primary | QQ groups, QQ private support | Best current local demo path. |
| Web chat | Primary demo | Website landing page, support widget | Good for sales demos and customers without bot credentials. |
| WeChat personal bridge | Internal only | Owner remote control | Do not sell as a customer-facing automation without checking account risk. |
| WeCom / Enterprise WeChat | Planned | safer business chat support | Better for paid customers than personal WeChat. |
| Telegram | Planned | global creator communities | Straightforward bot API, good for non-China demos. |
| Discord | Planned | creator/server communities | Good API, useful for international buyers. |
| Feishu/Lark | Planned | teams and course operations | Good for internal workflow and handoff. |

## Adapter Contract

Each adapter should expose:

- inbound message normalization
- outbound text send
- outbound image/file send
- outbound voice send when supported
- allowed sender/group controls
- message history ID mapping
- health check

## Rollout Order

1. QQ official/AstrBot
2. Web chat demo
3. Telegram bot
4. WeCom/Enterprise WeChat
5. Discord
6. Feishu/Lark

## Voice Policy

Voice output must be converted to platform-safe formats:

- QQ official: WAV input converted to Tencent SILK by AstrBot; WAV must use a supported sample rate such as 24000 Hz.
- Web: MP3 or WAV.
- Telegram/Discord: usually OGG/Opus or MP3 works better.
- WeCom/Feishu: check platform-specific upload requirements per customer.

## Commercial Boundary

For paid installs, prefer official bot APIs and business accounts. Personal
account bridges can be used for owner-side remote control, but should not be
sold as guaranteed customer infrastructure.
