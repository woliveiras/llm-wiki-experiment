SGLang is an inference server for shared model serving, cited for the tradeoff between batch size, KV-cache use, and memory.

## What it is

Named with vLLM as a scheduler for shared inference. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Larger batches and fuller KV caches improve throughput but increase memory pressure; reducing concurrency avoids out-of-memory errors at the cost of peak throughput. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Code Puppy can target a local SGLang endpoint. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- None given.

## Related

- [[tools/vllm]]
- [[tools/code-puppy]]
- [[concepts/inference-capacity-economics]]
- [[sources/sglang-hyperparameter-tuning-docs]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
