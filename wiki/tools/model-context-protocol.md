The Model Context Protocol (MCP) connects agents to tool servers; the blog discusses it for tool access and, here, for where local MCP servers run.

## What it is

The post does not define MCP. It discusses local `stdio` MCP servers configured in Codex's `config.toml`. ([[posts/how-codex-sandboxes-local-commands]])

## What the blog says

- Codex normally starts a configured MCP server as a separate process outside the shell sandbox; the server owns a different execution boundary and acts with its own process permissions. ([[posts/how-codex-sandboxes-local-commands]])
- A server that can read arbitrary files or open network connections keeps that capability even if a Codex profile denies it to test commands. ([[posts/how-codex-sandboxes-local-commands]])
- Inspect a local server's executable, arguments, and environment before connecting it to a workspace. Launching it with `codex sandbox` gives it an explicit profile, which differs from Codex controlling a server already running on the host. ([[posts/how-codex-sandboxes-local-commands]])

## Version-specific claims

- Codex MCP launch behavior as described on November 23, 2026. ([[posts/how-codex-sandboxes-local-commands]])

> Maintainer note: other wiki pages mention MCP from earlier posts, for example "MCP standardizes tools but does not authorize them" in [[concepts/least-privilege-credentials]], MCP servers as harness parts in [[concepts/agent-harness]], and Copilot's Sentry MCP server. Those claims were not copied here; this page holds only this post's claims so far.

## Related

- [[concepts/process-boundary-inheritance]]
- [[concepts/least-privilege-credentials]]
- [[concepts/agent-harness]]
- [[tools/codex]]
- [[posts/how-codex-sandboxes-local-commands]]
