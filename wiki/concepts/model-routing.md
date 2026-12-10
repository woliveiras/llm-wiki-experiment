Model routing sends each coding workload to a backend chosen by task class, sensitivity, latency, and cost, with a controlled fallback to external frontier models.

## Definition

A router selects a backend by task class, repository sensitivity, required context, measured success, latency budget, queue depth, regional availability, and cost. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Autocomplete and autonomous work have different performance envelopes; one route for both wastes capacity and reduces reliability. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Typical requirements: inline completion needs very low latency and a smaller specialized model; embeddings need stable, cheap output; chat needs moderate reasoning; code editing needs reliable tool use; autonomous agents need long context, planning, and durable state; difficult debugging often needs a frontier fallback. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Routing is about capability as well as cost: a completion model may call tools poorly, and a reasoning model may be too slow for completion. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Start with auditable rules: embeddings on a private model, completion on a low-latency pool, no external inference for sensitive repositories, and frontier models for difficult debugging only when policy permits. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Mistral Code assigns separate models to completion, embeddings, agentic work, and chat; Cloudflare sends repetitive work to Workers AI and most complex agentic requests to frontier providers. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- External fallback acknowledges uneven model capability. Infralovers falls back to Anthropic for architecture, difficult debugging, security review, novel problems, and long contexts; GitLab supports per-feature hybrid configuration. Unlike individual subscriptions, these routes share approved providers, credentials, retention terms, budgets, and audit rules. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Make fallback explicit, observable, and policy-bound, define eligibility before source leaves the private boundary, and track each fallback reason. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- "Available on the cluster" does not mean "approved for autonomous execution"; private completion with external agentic reasoning can remain the steady state. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

- Fallback rate and route selection belong in observability; a cheaper token that produces more failed edits is not cheaper. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

> Maintainer note: [[concepts/subagent]] from the loop posts also assigns narrow roles, but to agents rather than to models. The posts do not connect the two.

## Related

- [[concepts/internal-ai-gateway]]
- [[concepts/internal-coding-agent-platform]]
- [[concepts/inference-topology]]
- [[concepts/inference-capacity-economics]]
- [[concepts/harness-evaluation]]
- [[tools/mistral-code]]
- [[tools/mellum]]
- [[tools/workers-ai]]
- [[tools/gitlab-duo-self-hosted]]
- [[sources/infralovers-mac-mini-opencode]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
