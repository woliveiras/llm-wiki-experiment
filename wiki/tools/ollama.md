Ollama is a local model runner used in the blog's examples to serve models on a developer machine or a shared team server.

## What it is

The post does not describe Ollama itself; it appears as the serving layer in two examples. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Infralovers ran Ollama on a Mac Mini M4 with 32 GB behind Headscale and Tailscale, exposing Qwen3-Coder 30B and Llama 3.1 8B to OpenCode clients over an OpenAI-compatible endpoint. Responses slowed noticeably with three or more developers on the same model. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- JetBrains Mellum-all runs locally through Ollama or LM Studio. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- Infralovers' configuration as of March 3, 2026. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Related

- [[tools/opencode]]
- [[tools/mellum]]
- [[concepts/inference-topology]]
- [[sources/infralovers-mac-mini-opencode]]
- [[sources/jetbrains-mellum-local]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
