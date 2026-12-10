OpenAI coding agent that runs local commands inside a host process sandbox shaped by permission profiles, approval policies, and per-OS backends.

## What it is

A coding agent that sandboxes the local commands it runs ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]). By default it runs sandboxed commands in a host process sandbox: the command keeps the host OS, which applies filesystem and network policy to it and its descendants ([[posts/how-codex-sandboxes-local-commands]]).

> Maintainer note: "From OpenAI" is supported by the post's statement that OpenAI describes the Windows transition and by the OpenAI-authored references ([[posts/how-codex-sandboxes-local-commands]]).

## What the blog says

- Presented as one concrete example of the host-sandbox model ([[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]).
- Three settings decide a command's boundary: permission profile, approval policy, host backend ([[posts/how-codex-sandboxes-local-commands]]).
- Backends: [[tools/seatbelt]] on macOS, [[tools/bubblewrap]] on Linux, [[tools/microsoft-execution-container]] on compatible Windows devices ([[posts/how-codex-sandboxes-local-commands]]).
- The sandbox covers the launched command and inheriting descendants, not the editor, its terminal, long-running services, or local `stdio` MCP servers ([[posts/how-codex-sandboxes-local-commands]]).
- Codex normally starts a configured MCP server as a separate process outside the shell sandbox; `codex sandbox` can launch it under an explicit profile ([[posts/how-codex-sandboxes-local-commands]]).
- To debug, inspect the configuration Codex actually loaded ([[posts/how-codex-sandboxes-local-commands]]).
- Offers CLI, IDE, app, cloud worktrees, sandboxing, skills, MCP, and subagents; useful for a measurable handoff with implementation in one environment and independent verification in another ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- API usage is a separate billing route from Codex plans ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Named among agents that can read files, run commands, use browsers, or call APIs depending on setup; the isolation advice applies to it too ([[posts/running-a-bot-without-access-to-personal-files]]).

## Version-specific claims

- Built-in `:workspace` profile: workspace and system temp writes, `.git` and `.codex` protected, network off by default (post dated 2026-11-23) ([[posts/how-codex-sandboxes-local-commands]]).
- `default_permissions` selects a profile and `[permissions]` defines custom ones; `sandbox_mode` and `sandbox_workspace_write` follow a compatibility path, and a loaded `sandbox_mode` can take precedence (2026-11-23) ([[posts/how-codex-sandboxes-local-commands]]).
- Managed requirements can limit which profiles a session may use (2026-11-23) ([[posts/how-codex-sandboxes-local-commands]]).
- Linux backend can route traffic through the Codex proxy and sets `no_new_privs` (2026-11-23) ([[posts/how-codex-sandboxes-local-commands]]).
- Windows is transitioning from an earlier implementation to MXC on compatible devices (2026-11-23) ([[posts/how-codex-sandboxes-local-commands]]).
- The post cites Codex CLI release 0.171.0 (2026-11-20) but ties no specific claim to it ([[posts/how-codex-sandboxes-local-commands]]).
- As of 2026-11-25: Plus US$ 20; Pro US$ 100, US$ 200, or US$ 500 by usage route; Business from US$ 25 per seat (Standard) or US$ 125 (Premium), with annual equivalents ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## Related

- [[concepts/process-sandbox]]
- [[concepts/permission-profile]]
- [[concepts/approval-policy]]
- [[concepts/execution-boundary]]
- [[tools/seatbelt]]
- [[tools/bubblewrap]]
- [[tools/microsoft-execution-container]]
- [[sources/bolin-2026-inside-the-codex-sandbox]]
- [[sources/openai-codex-permissions-docs]]
- [[sources/openai-agent-approvals-security-docs]]
- [[sources/openai-codex-cli-release-0-171-0]]
- [[posts/how-codex-sandboxes-local-commands]]
- [[posts/how-process-sandboxes-containers-and-microvms-isolate-code]]
- [[concepts/agent-harness]]
- [[concepts/cost-per-accepted-task]]
- [[tools/claude-code]]
- [[sources/openai-codex-pricing-docs]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
