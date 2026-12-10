OpenCode is a coding-agent client that the post names as a model-neutral replacement for per-seat clients, and cites in two internal deployments.

## What it is

A coding-agent client. The post does not describe its internals. It appears as the client Cloudflare distributed internally and as the client Infralovers ran against a shared local endpoint. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Cloudflare distributed OpenCode behind one discovery and authentication endpoint. Shared provider, MCP, agent, command, and permission configuration comes from that endpoint, with local overrides for selected defaults. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Infralovers' developers ran OpenCode locally against a shared OpenAI-compatible endpoint on a Mac Mini. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Infralovers warns that not every local model supports the tool-calling behavior OpenCode requires. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The cost post gives OpenCode Go prices of US$ 10 or US$ 40 per month, and Go Teams from US$ 20 per member with a two-member minimum, at the commercial cutoff. It says Console PAYG adds gateway charges and a separate prepaid top-up. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]], [[sources/opencode-go-plan]], [[sources/opencode-docs]])
- The cost post says local execution moves hardware, energy, memory, maintenance, and idle capacity onto the user. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- In the post's OpenBot setup, the user picks OpenCode as the provider. If the server offers a download, the server installs it, and the user connects a model marked Free. The post says to use dedicated test credentials, not a personal provider account. ([[posts/running-a-bot-without-access-to-personal-files]], [[tools/openbot]])

## Version-specific claims

- Plan prices are as the cost post documented them at the commercial cutoff (November 25, 2026). Not verified.

- None. The post gives no OpenCode version. Cloudflare's rollout is dated to its April 20, 2026 post, and Infralovers' test to March 3, 2026, as the post states.

## Related

- [[tools/code-puppy]]
- [[concepts/control-plane-replacement]]
- [[concepts/ai-gateway]]
- [[sources/cloudflare-internal-ai-engineering-stack-2026]]
- [[sources/infralovers-mac-mini-opencode-2026]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[sources/opencode-providers]]
- [[tools/openbot]]
- [[posts/running-a-bot-without-access-to-personal-files]]

