An internal coding-agent platform is the set of layers a company operates around coding agents, from client and identity through routing, inference, tools, sandboxes, observability, and versioned configuration.

## Definition

The post's recurring architecture has ten layers; each can be a product, an internal service, or absent. Together they form the coding-agent harness, with the diagram focused on who operates each layer. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

1. Developer client or coding agent
2. Corporate identity and policy
3. Internal AI gateway
4. Task and model router
5. Company-operated (self-hosted) inference
6. Approved external fallback
7. Context and tool plane
8. Execution sandbox
9. Observability and governance
10. Version-controlled configuration and evaluations

## What the blog says

- A model-neutral UI with personal API keys and arbitrary configuration is not an internal platform. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Context tools and execution stay separate from inference because repository and shell access need their own authorization and audit policies. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- MCP can standardize tools but does not authorize them; each call needs an attributable identity and least-privilege scope, and tool descriptions consume context and influence behavior. Cloudflare's MCP portal (13 servers, more than 182 tools) and Zup's manifests treat this as a designed surface. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Version and review prompts, approved models, MCP definitions, agent policies, permissions, routing rules, and evaluations. Cloudflare compiles OpenCode configuration from source; Zup promotes changes through development, staging, and production. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Observability should record latency, queue time, cache reuse, route selection, tool failures, sandbox violations, test results, acceptance, task completion, retries, and fallback rate, matched to the workload. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Zup's experience: the model simplified reasoning but did not replace orchestration, state, or guardrails. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Tensions and open questions

> Maintainer note: [[posts/how-to-build-a-reliable-coding-agent-harness]] defines the harness by verification responsibilities; this post's layers describe operational ownership and overlap only partly (sandbox, observability, evaluations). See [[concepts/agent-harness]].

> Maintainer note: "internal coding-agent platform" is my page name; the post calls it "the recurring internal architecture."

## Related

- [[concepts/agent-harness]]
- [[concepts/internal-ai-gateway]]
- [[concepts/model-routing]]
- [[concepts/process-sandbox]]
- [[concepts/least-privilege-credentials]]
- [[concepts/trajectory-observability]]
- [[concepts/harness-evaluation]]
- [[concepts/control-plane-ownership]]
- [[tools/cloudflare-ai-gateway]]
- [[tools/zup-codegen]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
