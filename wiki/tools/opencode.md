OpenCode is a coding-agent client that the post names as a model-neutral replacement for per-seat clients, and cites in two internal deployments.

## What it is

A coding-agent client. The post does not describe its internals. It appears as the client Cloudflare distributed internally and as the client Infralovers ran against a shared local endpoint. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## What the blog says

- Cloudflare distributed OpenCode behind one discovery and authentication endpoint. Shared provider, MCP, agent, command, and permission configuration comes from that endpoint, with local overrides for selected defaults. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Infralovers' developers ran OpenCode locally against a shared OpenAI-compatible endpoint on a Mac Mini. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Infralovers warns that not every local model supports the tool-calling behavior OpenCode requires. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])

## Version-specific claims

- None. The post gives no OpenCode version. Cloudflare's rollout is dated to its April 20, 2026 post, and Infralovers' test to March 3, 2026, as the post states.

## Related

- [[tools/code-puppy]]
- [[concepts/control-plane-replacement]]
- [[concepts/ai-gateway]]
- [[sources/cloudflare-internal-ai-engineering-stack-2026]]
- [[sources/infralovers-mac-mini-opencode-2026]]
