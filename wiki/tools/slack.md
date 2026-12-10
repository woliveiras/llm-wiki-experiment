Slack is a team messaging workspace. The post uses one Incoming Webhook to notify the Engineering Team when a triage candidate is waiting and when a maintainer records a decision.

## What it is

A messaging platform. An Incoming Webhook is a URL that accepts a JSON payload and posts it to one channel. The post uses `curl` with a Block Kit style payload. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/slack-incoming-webhooks]])

## What the blog says

- Slack has one job in the flow: tell people that a decision is waiting. The decision itself is recorded in GitHub. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The webhook URL is stored as the GitHub Actions secret `SLACK_WEBHOOK_URL`. The post says never to commit, print, or place it in an example issue, because Slack revokes leaked URLs. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The first message comes from the workflow that opens the triage issue. A second message comes from the decision workflow when a label is applied. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The Slack message links to the GitHub issue and shows only enough context to decide whether to investigate. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Version-specific claims

- The claim that Slack actively revokes leaked webhook URLs is the post's statement. Not verified here.
- The webhook setup steps are as the post describes them in August 2026. The Slack documentation page is listed in the source page. Not verified here.

## Related

- [[tools/github-actions]]
- [[concepts/human-authorization-gate]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
