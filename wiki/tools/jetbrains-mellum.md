Mellum is JetBrains' code-completion model, built from scratch to run fill-in-the-middle completion cheaply, and offered through cloud, local, and enterprise deployments.

## What it is

A model family the post describes as a vendor-operated completion model, not an employee agent platform. It targets fewer than four billion parameters and uses a code-specific vocabulary. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[sources/jetbrains-mellum-training-2025]])

## What the blog says

- JetBrains built Mellum because general chat models cost too much, responded too slowly, and lacked reliable fill-in-the-middle completion. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[sources/jetbrains-mellum-training-2025]])
- The team pretrained a four-billion-parameter base model on about three trillion sampled tokens, with an 8,192-token context window. The run took about 15 days on 16 nodes with eight H100 GPUs each. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- JetBrains' cloud completion had used the custom model since the 2024.2 release. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Mellum runs locally through Ollama or LM Studio, and JetBrains' enterprise documentation recommends a shared GPU machine for small organizations and a multi-node deployment for larger ones. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The post's lesson: separate completion, retrieval, editing, and hard debugging into services with their own latency targets and update cycles. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- Pretraining details are from JetBrains' April 2025 post. The post dates cloud use to the 2024.2 release. Local and enterprise options are described as of the post's cited JetBrains documentation, with no date given.

> Maintainer note: The post gives both "fewer than four billion parameters" and "the four-billion-parameter base model." It does not say whether these are the same model.

## Related

- [[tools/codecompose]]
- [[concepts/model-routing]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
