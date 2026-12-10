CodeCompose is Meta's internal code-completion system, built on a fine-tuned InCoder model served from an internal GPU tier.

## What it is

A client-server completion system fine-tuned on Meta's internal source code. A Rust language server handled requests from VS Code, Android Studio, notebooks, and other clients, plus telemetry, debouncing, and caching; an A100 GPU tier ran inference. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Optimized for completion latency, not agent throughput: no batching, a 20-millisecond typing pause, and caching of duplicate contexts. Long-running agents instead need continuous batching, large KV caches, durable execution, and queue management. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Deployment snapshot: 4.5 million suggestions for 16,000 engineers, 22% acceptance, an estimated 8% of typed changed code from accepted suggestions, rolled out to all Meta engineers. These are implementing-team measurements, not an independent study. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- It does not replace Claude Code or Codex: it could not inspect a repository, run tests, recover from a failed build, or open a patch. It shows companies internalized the completion layer before modern agents. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- Figures come from the 2023 paper. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

> Maintainer note: the post says "more than nine languages" in one paragraph and "nine languages" in another.

## Related

- [[concepts/replacement-levels]]
- [[concepts/model-routing]]
- [[concepts/inference-topology]]
- [[tools/mellum]]
- [[sources/meta-codecompose-paper]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
