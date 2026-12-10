Slack is a team messaging product, used in the blog's Sentry triage design only to notify the team that a decision is waiting.

## What it is

The post sends messages through a Slack Incoming Webhook created in a Slack app and pointed at the Engineering Team's triage channel. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- Slack "has one job": tell the team a decision is waiting. The message links to the GitHub triage issue with only enough context to decide; the decision stays in a GitHub label or Environment approval for the audit trail. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Slack must not be the source of record for approvals or pilot metrics. See [[concepts/approval-policy]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The webhook URL is a secret: never commit, print, or paste it; store it as a GitHub Actions secret. Slack revokes leaked webhook URLs. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Messages carry sanitized metadata only, never complete event payloads. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Version-specific claims

- The seven setup steps for Incoming Webhooks (create app, open Incoming Webhooks, enable, Add New Webhook to Workspace, choose channel, authorize, copy URL) are as of August 2026. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Related

- [[tools/github-actions]]
- [[sources/slack-incoming-webhooks]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
