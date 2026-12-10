Ollama is a local model runtime that the post names in two shared-machine setups, one proof of concept and one client path.

## What it is

A runtime for running models on local hardware. The post mentions it in Infralovers' shared-server test and as a way to run JetBrains' Mellum locally. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Infralovers ran Ollama on a Mac Mini M4 with 32 GB of memory, behind a self-hosted Headscale control server and Tailscale clients. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The example exposed Qwen3-Coder 30B and Llama 3.1 8B locally, with Claude Sonnet 4.5 as fallback. Response time slowed when three or more developers shared the same model. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- JetBrains' Mellum runs on a developer's machine through Ollama or LM Studio. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[tools/jetbrains-mellum]])

## Version-specific claims

- The Infralovers test is dated March 3, 2026 as the post states. The post gives no Ollama version.

> Maintainer note: The post says the shared model had 14 billion parameters in one paragraph and exposed a 30-billion-parameter model in another. The post does not resolve which model the slowdown describes.

## Related

- [[tools/vllm]]
- [[concepts/private-inference]]
- [[sources/infralovers-mac-mini-opencode-2026]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
