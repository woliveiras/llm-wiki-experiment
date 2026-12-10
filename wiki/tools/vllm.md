vLLM is an inference server that schedules shared model serving with batching, KV and prefix caching, and quantization.

## What it is

Named with SGLang as a scheduler for shared inference. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Batching raises accelerator utilization; KV and prefix caching avoid recomputing shared prefixes; quantization trades quality and compatibility for memory and capacity. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Prefix caching skips computation for shared prompt prefixes but does not accelerate generation of new tokens. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Code Puppy can target a local vLLM endpoint. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- GitLab's vLLM reference (for gpt-oss-120b) notes context length and concurrency compete for VRAM. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- Docs linked at `latest`, so behavior may change. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Related

- [[tools/sglang]]
- [[tools/code-puppy]]
- [[tools/gitlab-duo-self-hosted]]
- [[concepts/inference-capacity-economics]]
- [[sources/vllm-prefix-caching-docs]]
- [[sources/gitlab-vllm-gpt-oss-120b-reference]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
