An internal AI gateway is a single model-neutral endpoint that sits between approved coding tools and model backends and centralizes credentials, policy, and cost attribution.

## Definition

The stable contract between tools and model backends, exposed through an OpenAI-compatible API or an internal protocol. It centralizes credentials, retention, metadata, rate limits, cost attribution, and failover while decoupling client and provider. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Cloudflare's proxy Worker validates the employee token, strips user authorization headers, injects a server-side AI Gateway credential, and forwards to the selected provider; no provider API keys remain on developer machines. An anonymous UUID gives per-user cost attribution without employee email in provider metadata. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Identity sits in front of the gateway: SSO and short-lived credentials make access revocable; RBAC, repository permissions, quotas, model allowlists, and sensitivity policies use the same employee identity. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- GitLab customers can run the AI Gateway with self-hosted, cloud-hosted, or hybrid backends. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- In the staged path, stage 2 introduces the gateway (one endpoint, no provider keys on laptops, minimal metadata), and an organization can stop there with external inference. Stage 3 connects it to SSO and treats it as production security infrastructure. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Risks: a gateway can become a bottleneck, and centralization creates a high-value service that must be reliable and secure. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

- The post says to retain "only enough metadata" for attribution and diagnosis, while the observability layer asks for many signals (route, fallback, tool failures, outcomes). It does not say how to balance the two. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

> Maintainer note: the tension above is my reading of two sections; the post does not present them as conflicting.

## Related

- [[concepts/internal-coding-agent-platform]]
- [[concepts/control-plane-ownership]]
- [[concepts/model-routing]]
- [[concepts/least-privilege-credentials]]
- [[tools/cloudflare-ai-gateway]]
- [[tools/gitlab-duo-self-hosted]]
- [[sources/cloudflare-internal-ai-engineering-stack]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
