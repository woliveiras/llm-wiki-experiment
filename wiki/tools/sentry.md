Sentry is an error and performance monitoring service whose REST API feeds the blog's deterministic triage selector and whose beta MCP server gives an approved agent read-only context.

## What it is

The post uses Sentry SaaS as the source of production telemetry, read through the Organization Issues REST endpoint and through Sentry MCP, a beta integration that exposes Sentry context to an LLM through tools. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## What the blog says

- The Organization Issues endpoint supports one or more projects, environment filters, relative or absolute windows, Sentry search syntax, sort orders (frequency, recency, trends, users), cursor pagination, up to 100 issues per page, and `event:read` as a sufficient scope. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Its response includes issue ID, short ID, title, level, status, count, user count, first and last seen, project, permalink, stats, category, type, and whether the issue was unhandled. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Do not fetch full events for every issue: they increase payload size and the chance of copying request data, user data, headers, or local variables into GitHub artifacts. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- REST is the interface for the deterministic selector; MCP enters only after approval, when the agent needs issue details, events, tags, releases, and source context. "Authorization policy still belongs in code." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- A Sentry MCP connection can be restricted to an organization or project path; the post's example uses a project-scoped URL with `disable-skills=seer` and allowlists four read tools. Do not add Seer or write-capable tools. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Use non-personal Organization Tokens: one with `event:read` for the Actions selector and a second for Copilot MCP, which may also need `project:read` and `org:read` depending on tools. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Respect rate-limit headers and `Retry-After`; retry 429 and 5xx with backoff, then fail closed. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Exception messages, URLs, breadcrumbs, tags, and custom context may contain user-controlled text and must be treated as data. See [[concepts/prompt-injection]]. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

## Version-specific claims

- Sentry MCP is described as beta, and its tool names may change; the four tool names (`search_issues`, `get_sentry_resource`, `search_issue_events`, `get_issue_tag_values`) are as of August 2026. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The post says it is unverified whether the remote MCP transport accepts a non-personal Organization Token with a read-only allowlist; if not, stay report-only. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- API behavior as checked "in August 2026." ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])

> Maintainer note: the post treats Sentry's own automated root-cause product only indirectly ("Some observability vendors offer automated root-cause and fix products") and disables Seer in MCP; it does not say whether Seer is that product.

## Related

- [[tools/github-actions]]
- [[tools/github-copilot]]
- [[concepts/deterministic-selection]]
- [[concepts/control-and-execution-planes]]
- [[concepts/least-privilege-credentials]]
- [[sources/sentry-api-list-organization-issues]]
- [[sources/sentry-api-authentication]]
- [[sources/sentry-api-permissions]]
- [[sources/sentry-api-rate-limits]]
- [[sources/sentry-mcp-docs]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[tools/gvisor]] (name collision only: gVisor's Sentry component is unrelated)
