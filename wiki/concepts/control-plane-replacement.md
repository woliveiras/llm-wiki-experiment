Control-plane replacement moves identity, policy, tools, routing, and telemetry into an internal client or gateway while model inference may stay with external providers.

## Definition

The post's first level of replacement. A company replaces a per-seat client or agent with a model-neutral, centrally governed interface. Inference may still come entirely from paid APIs. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- The post names Cloudflare, Walmart, and Zup as examples of this level. It notes that Zup does not claim to have replaced a named subscription, and that Cloudflare still sends a minority of measured volume to Workers AI. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Cloudflare's proxy injects the server-side gateway credential, so no provider API keys remain on developer machines. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- In Cloudflare's provider breakdown for the previous month, frontier providers still handled 91.16% of measured volume. Its control plane came before its inference change. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Control-plane ownership lets a company change inference backends later without migrating developers. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The post says control-plane ownership does not guarantee savings or quality. A gateway can become a bottleneck, and an internal client can lag commercial products. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

> Maintainer note: "Control plane" is the post's term, not a standard. The post does not say how much of a company's traffic must move before the replacement counts as complete.

> Maintainer note: The post says the three levels do not form a maturity ladder. A regulated bank may buy an on-premises product, and a small company may never justify GPUs.

## Related

- [[concepts/ai-gateway]]
- [[concepts/private-inference]]
- [[concepts/model-routing]]
- [[concepts/capacity-pool-economics]]
- [[concepts/harness-engineering]]
- [[tools/opencode]]
- [[tools/code-puppy]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
