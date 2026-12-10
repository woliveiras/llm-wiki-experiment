An internal AI gateway is a single model-neutral endpoint between developer tools and model backends that centralizes credentials, policy, metadata, and routing.

## Definition

The stable contract between tools and model backends, exposed through an OpenAI-compatible API or an internal protocol. It centralizes credentials, retention, metadata, rate limits, cost attribution, and failover while decoupling the client from the provider. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- The post presents the gateway as one endpoint for all approved tools and backends. Clients then need no provider keys. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Cloudflare's proxy Worker checks the employee token, removes user authorization headers, injects the server-side gateway credential, and forwards each request to the chosen provider. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- An anonymous per-user identifier lets Cloudflare attribute cost without sending employee email to providers. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The post recommends retaining only enough metadata for cost attribution and diagnosis, and treating the gateway as production security infrastructure. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- A gateway is a high-value service. It can become a bottleneck, so it must be reliable and secure. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The post treats a gateway with external inference as a complete stopping point. The organization still gains policy, visibility, and provider portability. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

> Maintainer note: The component list is the post's synthesis, drawn from Cloudflare's design and the post's own recommendations. No single cited source names all of these components.

> Maintainer note: The post does not give a retention period or metadata schema for the gateway. Those choices are left to the implementer.

## Related

- [[concepts/control-plane-replacement]]
- [[concepts/model-routing]]
- [[concepts/safe-execution]]
- [[tools/opencode]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
