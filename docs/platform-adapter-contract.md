# Platform Adapter Contract

Each platform adapter should implement the same behavior so business logic can
stay portable.

## Required Capabilities

```json
{
  "platform_id": "qq_official",
  "display_name": "QQ Official",
  "supports_private_chat": true,
  "supports_group_chat": true,
  "supports_text": true,
  "supports_image": true,
  "supports_file": true,
  "supports_voice": true,
  "supports_proactive_message": true
}
```

## Inbound Event

```json
{
  "platform_id": "qq_official",
  "session_id": "default:FriendMessage:...",
  "sender_id": "...",
  "sender_name": "",
  "message_type": "private",
  "text": "用户消息",
  "attachments": [],
  "created_at": "2026-06-01T10:00:00Z"
}
```

## Outbound Message

```json
{
  "session_id": "default:FriendMessage:...",
  "parts": [
    {"type": "plain", "text": "回复内容"},
    {"type": "record", "path": "/path/to/audio.wav"}
  ]
}
```

## Health Check

```json
{
  "ok": true,
  "platform_id": "qq_official",
  "bot_online": true,
  "can_send_text": true,
  "can_send_voice": true
}
```

## Error Rules

- Adapter errors must include platform, session, operation, and retryability.
- Voice conversion errors must show sample rate and format.
- Missing permissions must be surfaced as setup issues, not silent failures.
