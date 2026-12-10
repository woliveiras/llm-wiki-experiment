CodeCompose is Meta's internal code-completion system, built on a fine-tuned InCoder model, documented in a 2023 paper and described by the post as a production completion layer.

## What it is

A client-server completion system with a Rust language server that serves VS Code, Android Studio, notebooks, and other clients. An A100 GPU tier ran inference. The post places it on the completion layer, not the agent layer. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[sources/meta-codecompose-2023]])

## What the blog says

- The system was built on InCoder and fine-tuned on Meta's internal source code across more than nine languages. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- It optimized completion latency: it answered requests immediately, waited for a 20-millisecond typing pause, and cached duplicate contexts. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- In the paper's deployment snapshot, it produced 4.5 million suggestions for 16,000 engineers, with a 22% acceptance rate. The authors estimated 8% of typed changed code came from accepted suggestions. The post calls these implementing-team measurements. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- CodeCompose does not replace Claude Code or Codex. It could not inspect a repository, run tests, recover from a failed build, or open a patch. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- The deployment figures are from the 2023 paper, as the post reports them. The post does not give a later version.

## Related

- [[tools/jetbrains-mellum]]
- [[concepts/model-routing]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
