# Acceptance Checklist

Use this checklist before marking a customer install as delivered.

## Install

- Deployment directory exists under `/Volumes/ssd/servers` or customer-approved equivalent.
- `.env` exists and secrets are not committed to source control.
- `docker compose config` passes.
- Required ports are documented.
- Backup location is documented.
- `./open-client.sh` opens the client.
- `./configure-ai.sh` has been run or intentionally skipped with reason.
- Client package can install locally if sold as a client deliverable.

## Assistant

- Assistant name, role, tone, and safe fallback are configured.
- FAQ sources exist.
- Handoff rules exist.
- At least 10 customer-specific FAQ entries are loaded.
- Assistant refuses or hands off sensitive topics.

## Platform

- Inbound message received.
- Text reply sent.
- Image/file send tested if included.
- Voice reply tested if included.
- Allowed sender/group rules are configured.
- Operator can disable the bot quickly.

## Operations

- Customer has a short usage guide.
- Customer knows how to update FAQ files.
- Customer knows where logs are.
- Customer knows how to back up `.env`, `config/`, `knowledge/`, and `data/`.
- Customer knows how to uninstall or stop services.
- Customer knows what is not automated.
- A 7-day tuning window is recorded.

## Release Package

- Client package contains install and launch entry points.
- Service package contains install, verify, start, stop, status, and logs entry points.
- AI config package contains install and configure entry points.
- Combined bundle installs all three package bodies.
- Release package audit passes.

## Demo Script

1. Ask a common FAQ.
2. Ask a pricing or enrollment question.
3. Ask for a daily summary.
4. Ask for an announcement draft.
5. Trigger an operator handoff case.
6. Test voice output if enabled.
