Capacity-pool economics compares a per-seat subscription, which allocates an entitlement to one developer, with an internal platform that allocates requests across shared infrastructure.

## Definition

The post's model for comparing a subscription with an internal platform. A subscription pays for seats, plan limits, or vendor tokens. An internal platform pays for accelerator time, utilization, licenses, staff, and fallback APIs. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- A subscription allocates an entitlement to a developer. An internal platform allocates requests across shared inference, storage, networking, and operations. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Self-hosting fits high, predictable, pooled demand, repeated workloads, controlled-data requirements, smaller models that pass internal evaluation, and an existing platform team. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Subscriptions or APIs fit sporadic usage, small teams, unpredictable concurrency, frontier-quality needs, limited operations capacity, or urgency. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Owned or reserved GPUs are expensive at low utilization, while peak concurrency can need capacity that sits idle most of the day. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Cloudflare estimated that a mid-tier proprietary model would cost $2.4 million per year for one security workload, and that Workers AI was 77% cheaper. The post calls this one large, repetitive workload, not a general break-even. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[sources/cloudflare-internal-ai-engineering-stack-2026]])
- Centralization makes workload cost visible, which makes ownership choices possible. It does not guarantee savings. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

> Maintainer note: The post gives no universal break-even point and no measured cost for any company's self-hosted fleet. Cloudflare's 77% figure is an estimate, and the post labels it that way.

> Maintainer note: The post's cost list (power, cooling, staff, patches, fallback) is not quantified anywhere in the post.

> Maintainer note: The cost post ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]) applies a similar break-even test to one developer's plan upgrade, using cost per accepted task, and does not discuss shared capacity. The two share the logic of comparing a fixed cost with utilization. This link is the wiki's synthesis.

## Related

- [[concepts/control-plane-replacement]]
- [[concepts/private-inference]]
- [[concepts/model-routing]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/infrastructure-overbuild]]. The same utilization logic at industry scale. This link is the wiki's synthesis, not a claim the platforms post makes.
- [[concepts/cost-per-accepted-task]]. The per-task measure the cost post uses for an individual plan decision.

