Cloudflare AI Gateway is the routing layer in Cloudflare's internal AI engineering stack, sitting behind a proxy Worker that injects server-side provider credentials.

## What it is

The gateway through which Cloudflare's internal coding traffic reaches external providers and Workers AI. The post describes it only through Cloudflare's internal deployment. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- A proxy Worker validates the employee token, removes user authorization headers, injects the server-side AI Gateway credential, and forwards to the selected provider; no provider API keys stay on developer machines. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Authentication runs through Cloudflare Access, company SSO, and a signed token from `cloudflared`. An anonymous UUID enables per-user cost attribution. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- An Access-protected MCP portal aggregates 13 production servers and more than 182 tools (GitLab, Jira, Sentry, Prometheus, internal services). Cloudflare also described a knowledge graph of more than 16,000 entities and isolated build-and-test environments; a background-agent layer is planned. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Company-reported figures for the 30 days before April 20, 2026: 3,683 active users in 295 teams (60% of about 6,100 employees, 93% of R&D), 47.95 million AI requests overall, 20.18 million monthly AI Gateway requests, 241.37 billion gateway tokens. The post warns these use different denominators and should not be added. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Provider breakdown for the previous month: OpenAI, Anthropic, and Google frontier models handled 13.38 million requests (91.16%); Workers AI 1.3 million (8.84%). ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- All figures are a snapshot from Cloudflare's April 20, 2026 post. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

> Maintainer note: 13.38M + 1.3M is about 14.7M, not the 20.18M monthly gateway requests; the post flags that the categories use different denominators, so this is not necessarily a contradiction.

## Related

- [[tools/workers-ai]]
- [[tools/opencode]]
- [[concepts/internal-ai-gateway]]
- [[concepts/control-plane-ownership]]
- [[sources/cloudflare-internal-ai-engineering-stack]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
