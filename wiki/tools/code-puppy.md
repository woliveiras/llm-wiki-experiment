Code Puppy is an open-source, MIT-licensed coding agent from Walmart engineers that supports multiple model providers and local OpenAI-compatible servers.

## What it is

A coding agent, with file and shell tools, `AGENTS.md` support, and MCP. Per the post's citation to the repository, prompts go directly to the configured provider unless the user selects a local vLLM, SGLang, or llama.cpp endpoint. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[sources/code-puppy-repository]])

## What the blog says

- Walmart's Code Puppy is the post's main example of a level-1 agent-layer replacement. Provider dependence is managed in the agent, while inference may still come from several suppliers. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Business Insider reported in June 2026 that Code Puppy had spread from engineers to other Walmart roles, motivated by provider flexibility, cost control, and avoiding lock-in. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]], [[sources/business-insider-japan-walmart-code-puppy-2026]])
- Walmart's CTO said the tool "supports the entire company." The post treats this and the user counts below as informal. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- A Walmart employee wrote in March 2026 that the program supported more than 30,000 associates and that more than 6,500 joined an update session. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The post says the evidence does not show Walmart's hosting topology, its local-versus-external split, or any canceled subscription. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- The adoption figures are dated March and June 2026 as the post reports them. The repository version is not given.

## Related

- [[tools/opencode]]
- [[concepts/control-plane-replacement]]
- [[concepts/model-routing]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
