Model routing chooses a model backend for each request from task class, repository sensitivity, required context, latency, cost, and measured success.

## Definition

The selection step in an internal platform. The post lists its inputs as task class, repository sensitivity, required context, measured success, latency budget, queue depth, regional availability, and cost. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Autocomplete and autonomous software work have different performance needs. Inline completion needs very low latency and high volume; autonomous agents need long context, planning, and error recovery. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Mistral Code assigns separate models to completion, embeddings, agentic work, and chat. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[tools/mistral-code]])
- JetBrains built Mellum because general chat models were too costly, too slow, and unreliable for inline completion. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[tools/jetbrains-mellum]])
- Cloudflare sends repetitive work to Workers AI while frontier models handle most complex agentic requests in its snapshot. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The post proposes starting rules: embeddings use a private model, completion uses a low-latency pool, sensitive repositories disallow external inference, and hard debugging reaches a frontier model only where policy allows. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Routing concerns capability as well as cost. A completion model may call tools poorly, and a reasoning model may be too slow for completion. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

> Maintainer note: The routing rules and the workload table are the post's proposal. The post does not measure any router's accuracy or savings.

> Maintainer note: The post says "measured success" should drive routing, but it does not describe how a company would measure it for each task class.

## Related

- [[concepts/ai-gateway]]
- [[concepts/private-inference]]
- [[concepts/capacity-pool-economics]]
- [[tools/mistral-code]]
- [[tools/jetbrains-mellum]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
