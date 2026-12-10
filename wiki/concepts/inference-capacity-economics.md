Inference capacity economics is the shift from paying for per-developer seats to paying for a shared pool of accelerators, licenses, staff, and fallback APIs.

## Definition

"A subscription allocates an entitlement to a developer; an internal platform allocates requests across shared inference, storage, networking, and operational capacity." ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Subscription costs follow seats, plan limits, or vendor tokens; internal costs follow accelerator time, utilization, licenses, staff, and fallback APIs. Idle seats and idle GPUs both cost money; the vendor's serving and upgrade work becomes the platform team's. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- When accelerators stay busy, continuous batching shares inference steps, prefix and KV caching avoid recomputing common prefixes, quantization fits more capacity in memory, and smaller models handle completion and retrieval. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Prefix caching skips computation for shared prompt prefixes; it does not accelerate generation of new tokens (vLLM docs). ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Context length and concurrency compete for the same VRAM (GitLab vLLM reference); larger batches and fuller KV caches raise throughput but also memory pressure (SGLang docs). ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Without isolated pools and budgets, one agent request can evict cache state or delay many completions; production needs capacity planning, backpressure, priorities, and graceful fallback. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Self-hosting fits high, predictable, pooled demand, repeated workloads, controlled-data requirements, models that pass internal evaluations, and an existing platform team. Subscriptions or APIs fit sporadic use, small teams, unpredictable concurrency, frontier-quality needs, or urgency. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- There is no universal break-even number. Cloudflare's 77% saving describes one enormous, repetitive security workload, not a bank, a 20-person startup, or autonomous debugging. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

> Maintainer note: [[concepts/harness-evaluation]] (harness post) says tokens are a resource measure, not money. This post makes the same point from the operator side: cost depends on utilization and staff, not token counts alone.

## Related

- [[concepts/model-routing]]
- [[concepts/inference-topology]]
- [[concepts/harness-evaluation]]
- [[concepts/loop-metrics]]
- [[tools/vllm]]
- [[tools/sglang]]
- [[tools/workers-ai]]
- [[sources/vllm-prefix-caching-docs]]
- [[sources/sglang-hyperparameter-tuning-docs]]
- [[sources/gitlab-vllm-gpt-oss-120b-reference]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
