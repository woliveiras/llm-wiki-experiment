Inference topology describes where model inference runs (laptop, shared server, on-premises, private cloud, distributed, hybrid), which the blog keeps separate from who owns the model or software.

## Definition

The post uses the terms narrowly ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]):

- On-device or laptop-local: runs on each developer's workstation without a shared service.
- Shared local server: receives team requests over an office network or VPN.
- On-premises: runs in a company-operated facility, possibly with commercially licensed software.
- Private cloud: a segregated cloud account, VPC, or dedicated capacity.
- Company-operated distributed: an organization-operated cluster or network (Meta's CodeCompose GPU tier, Cloudflare Workers AI).
- Hybrid policy: routes between private or company-operated models and approved external providers.
- Self-hosted: the organization deploys and operates the service; this says nothing about hardware location, model ownership, licensing, or fallback.

## What the blog says

- Public implementations favor shared inference over one large agentic model per laptop: shared serving pools bursty demand, batches work, centralizes upgrades, and enforces one policy boundary. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Laptop inference suits low-latency completion, offline work, and experimentation, but fragments capacity and governance. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- JetBrains exposes both patterns: Mellum on a developer machine through Ollama or LM Studio, and an enterprise package on a shared GPU machine or multi-node deployment. "Local" is a topology choice, not an ownership category. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Infralovers' Mac Mini experiment is the post's shared-local-server example. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

> Maintainer note: "inference topology" is my page name for the post's section "Local, private, on-premises, and self-hosted are not synonyms."

## Related

- [[concepts/replacement-levels]]
- [[concepts/model-routing]]
- [[concepts/inference-capacity-economics]]
- [[tools/mellum]]
- [[tools/ollama]]
- [[tools/workers-ai]]
- [[tools/codecompose]]
- [[sources/infralovers-mac-mini-opencode]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
