Mellum is JetBrains' small code-completion model, trained from scratch because general chat models were too slow, costly, and inconsistent for inline completion.

## What it is

A completion model targeting fewer than four billion parameters, with a code-specific vocabulary, optimized for JetBrains' completion interface. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Pretrained on about three trillion sampled tokens with an 8,192-token context window, for roughly 15 days on 16 nodes of eight H100 GPUs, then context-aware fine-tuning, language specializations, and preference optimization. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- JetBrains' cloud completion has used its custom model since the 2024.2 release. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Mellum-all runs locally through Ollama or LM Studio; the enterprise package recommends a shared GPU machine for small organizations and multi-node for larger ones, and requires a JetBrains access token. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- A vendor-operated completion model, not an employee platform replacing Claude Code. Lesson: separate completion, retrieval, editing, and debugging into services with distinct latency targets. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- Training details as of the April 2025 post; local options as of July 2025; cloud use since release 2024.2. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

> Maintainer note: the post says "fewer than four billion parameters" and then "the four-billion-parameter base model."

## Related

- [[tools/codecompose]]
- [[tools/ollama]]
- [[concepts/model-routing]]
- [[concepts/inference-topology]]
- [[sources/jetbrains-mellum-training]]
- [[sources/jetbrains-why-how-mellum]]
- [[sources/jetbrains-mellum-local]]
- [[sources/jetbrains-ide-services-mellum-docs]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
