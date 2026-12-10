OpenCode is a model-neutral coding agent that Cloudflare and Infralovers used as the developer client in front of internally controlled model endpoints.

## What it is

A coding agent client named among model-neutral interfaces a company can standardize on. The post does not describe its features beyond how the two cases deploy it. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Named among level-1 replacements for per-seat clients, alongside Continue, Code Puppy, Pi, and internal CLIs. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Cloudflare distributed OpenCode behind one discovery and authentication endpoint (`opencode auth login https://opencode.internal.domain`, described as "a command resembling" this). The endpoint returns shared provider, MCP, agent, command, and permission configuration; local configuration can override selected defaults. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Cloudflare compiles Markdown agent and command files with YAML frontmatter into schema-validated JSON; one deployment updates the environment of more than 3,000 people. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Infralovers developers ran OpenCode locally against a shared Ollama endpoint on a Mac Mini. Infralovers warns that not every local model supports OpenCode's required tool-calling behavior. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Named in the harness post's list of agents that add internal architecture and failure modes. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The buying guide describes OpenCode as open source, usable with BYOK, local runtimes, or its Console gateway. Go costs US$ 10 or US$ 40 per month; Go Teams starts at US$ 20 per member with a two-member minimum. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Its practical advantage is control: one agent can route across providers or run locally, but local hardware, energy, memory, maintenance, and idle capacity become the buyer's cost, and Console PAYG adds gateway charges and a separate prepaid top-up balance. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Attractive when provider choice or local execution is the constraint, "not merely as the cheapest logo." ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Appears as a provider option inside OpenBot; the tutorial picks it and a model marked Free, falling back to dedicated test credentials. See [[tools/openbot]]. ([[posts/running-a-bot-without-access-to-personal-files]])

## Version-specific claims

- Cloudflare's rollout is described as of its April 20, 2026 post; Infralovers' test as of March 3, 2026. No OpenCode version is given. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Prices, plans, and features as of the post's commercial cutoff, November 25, 2026; the post says to check them at checkout. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

> Maintainer note: the buying guide's feature matrix marks OpenCode ❌ for CLI/terminal, while [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]] describes Cloudflare distributing it with an `opencode auth login` command. The matrix is headed "Features mentioned for each tool," so ❌ may mean "not mentioned in this post" rather than "absent." Worth a human look.

## Related

- [[concepts/control-plane-ownership]]
- [[concepts/internal-ai-gateway]]
- [[tools/cloudflare-ai-gateway]]
- [[tools/ollama]]
- [[tools/continue]]
- [[tools/code-puppy]]
- [[sources/cloudflare-internal-ai-engineering-stack]]
- [[sources/infralovers-mac-mini-opencode]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/cost-per-accepted-task]]
- [[sources/opencode-intro]]
- [[sources/opencode-go]]
- [[sources/opencode-providers]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[tools/openbot]]
- [[posts/running-a-bot-without-access-to-personal-files]]
