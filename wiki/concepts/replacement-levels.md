Replacement levels are three distinct ways a company can replace an AI coding subscription: the client and control plane, private inference, or the full agent, model, and serving stack.

## Definition

The post separates three changes that can coexist, none of which implies that every external dependency disappeared. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

| Level | What changes | What may remain external |
|---|---|---|
| 1. Client and control plane | Agent, identity, policy, tools, routing, telemetry | Most or all model inference |
| 2. Private inference | Model endpoint and data boundary move into an approved environment | Product license, support, model license, some fallback |
| 3. Agent, model, and serving | Client, model development, customization, and inference run internally | Training infrastructure, selected APIs, undisclosed dependencies |

(Table condensed from the post.) ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Level 1 replaces a per-seat client with OpenCode, Continue, Code Puppy, Pi, an internal CLI, or another model-neutral interface; inference may still come entirely from paid APIs. Cloudflare, Walmart, and Zup illustrate it. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Level 2 is "private deployment, not free AI": the company may still pay for licenses, add-ons, support, and infrastructure. Mistral Code's ABANCA and planned Capgemini deployments and GitLab Duo Self-Hosted fit here. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Level 3 evidence comes from Samsung `code.i`, Meta CodeCompose, and Ant Group CodeFuse. "Owns most of the stack" is more accurate than "owns everything." ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The levels are not a maturity ladder: a regulated bank may transfer model risk to a vendor, a small company may not use enough inference to justify GPUs, and a model company may already own serving infrastructure. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Alibaba's reported switch to Qoder supports reasons to own the client boundary, but the post declines to classify it as level 3 because the inference boundary is undisclosed. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

- Companies rarely publish procurement records, routing policies, or subscription data, so most cases show what a company built, not what it canceled. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

> Maintainer note: "replacement levels" is my page name; the post uses "Level 1/2/3" headings under "Replacement means three different changes."

## Related

- [[concepts/control-plane-ownership]]
- [[concepts/inference-topology]]
- [[concepts/internal-coding-agent-platform]]
- [[tools/cloudflare-ai-gateway]]
- [[tools/code-puppy]]
- [[tools/zup-codegen]]
- [[tools/mistral-code]]
- [[tools/gitlab-duo-self-hosted]]
- [[tools/samsung-code-i]]
- [[tools/codecompose]]
- [[tools/codefuse]]
- [[tools/qoder]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
