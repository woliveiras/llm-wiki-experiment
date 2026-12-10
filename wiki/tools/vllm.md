vLLM is an inference-serving system that the post names for batching shared inference and reusing cached prompt prefixes.

## What it is

An inference server for large language models. The post cites its documentation on automatic prefix caching when describing how shared serving works. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[sources/vllm-automatic-prefix-caching-docs]])

## What the blog says

- vLLM and SGLang schedule shared inference. Batching raises accelerator utilization, and KV and prefix caching avoid recomputing shared prefixes. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Prefix caching skips computation for shared prompt prefixes. It does not speed up generating new tokens. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Larger batches and fuller KV caches raise throughput but also memory pressure. The post cites SGLang guidance on reducing concurrency to avoid out-of-memory errors. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[sources/sglang-hyperparameter-tuning-docs]])
- Local OpenAI-compatible servers, including vLLM, are the endpoints that Code Puppy can use. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[tools/code-puppy]])

## Version-specific claims

- None. The post names no vLLM version.

## Related

- [[tools/ollama]]
- [[concepts/private-inference]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
