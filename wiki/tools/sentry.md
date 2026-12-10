Sentry is an error and performance monitoring service. The post uses its Organization Issues REST API for weekly selection and its remote MCP server for read-only investigation by Copilot.

## What it is

A monitoring SaaS that groups production errors into issues. The post assumes Sentry SaaS, not self-hosted, and names a US region URL in its sample configuration. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- The weekly selector calls the Organization Issues endpoint with one project, one environment, an unresolved query, a seven-day window, frequency sort, and a limit of 100. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/sentry-api-list-organization-issues]])
- The selector token is an Organization Token limited to `event:read`, stored as the GitHub Actions secret `SENTRY_READ_TOKEN`. The post says not to use a personal token. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/sentry-api-permissions-scopes]])
- The Copilot MCP token is a separate Organization Token, stored as `COPILOT_MCP_SENTRY_ACCESS_TOKEN`. The post says it may need `project:read` and `org:read` for discovery and that write scopes are not needed. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Sentry MCP is described as a beta integration. A connection can be restricted to one organization and project path. The post allowlists four read tools and says not to add Seer or write-capable tools. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/sentry-mcp]])
- The post says the selector should respect rate-limit headers and `Retry-After`, and retry only 429 and 5xx responses. The shown code does not do this. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[sources/sentry-api-rate-limits]])
- The post says `userCount` can read zero for real affected users, so it should not be the only measure of impact. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Version-specific claims

- The Sentry MCP beta status, the tool names, and the `?disable-skills=seer` URL parameter are as the post describes them in August 2026. The post says to check them again before rollout. Not verified here.
- The Organization Issues parameters and response fields are as the post lists them. Not verified here.
- The region URL in the sample config is an example value from the post.

> Maintainer note: The post's assumptions say the Sentry data is SaaS and the relevant projects are symbolicated. If those assumptions fail, the post says to fix the foundations before adding an agent.

## Related

- [[tools/github-actions]]
- [[tools/github-copilot]]
- [[concepts/untrusted-observability-data]]
- [[concepts/safe-execution]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
