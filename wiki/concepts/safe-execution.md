Safe execution is the set of isolation and credential limits that bound what an agent loop can read, write, and send.

## Definition

Boundaries around an agent loop: isolated worktrees or branches, filesystem and network sandboxing, scoped credentials, and permissions matched to the task. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Each loop should work in an isolated branch or worktree, so its changes are reviewable, discardable, and separate from human work. ([[posts/hype-check-on-loop-engineering]])
- Sandboxing should restrict both filesystem and network access. Either one alone is incomplete. ([[posts/hype-check-on-loop-engineering]])
- Credentials should be scoped to the minimum needed, for example one repository and only the required actions. Publish rights should be absent unless publishing is the goal. ([[posts/hype-check-on-loop-engineering]])
- Permissions should match the task. A documentation freshness loop does not need production database access. ([[posts/hype-check-on-loop-engineering]])
- Agent autonomy should expand only after the environment is constrained. ([[posts/hype-check-on-loop-engineering]])
- The post names prompt injection, tool misuse, secret exposure, and accidental destructive operations as operational risks. ([[posts/hype-check-on-loop-engineering]])
- The post asks for ephemeral containers or microVMs that limit network egress, secrets, mounts, compute, lifetime, and repository tokens. A prompt saying not to push is not an authorization control. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- A worktree isolates checked-out files and the index, not processes, ports, databases, credentials, or network access. Each of those needs its own layer. ([[posts/why-git-worktrees-matter-coding-agents]], [[concepts/isolation-boundaries]])
- Safe execution has at least two goals that need different controls: coordination between tasks, and containment of possibly hostile code. ([[posts/coding-agent-execution-boundaries]], [[concepts/coordination-versus-containment]])
- A permission prompt and a sandbox are separate controls. Approval does not make a permitted command harmless. ([[posts/coding-agent-execution-boundaries]], [[concepts/permission-versus-sandbox]])
- Credentials that are reachable from the environment count as authority even when they are not stored in the container, such as a forwarded SSH agent. ([[posts/coding-agent-execution-boundaries]], [[concepts/ambient-authority]])
- The stronger local boundary is the smallest one that covers the task's triggered risks, and the agent should stop when that boundary is unavailable rather than continue on a weaker one. ([[posts/coding-agent-execution-boundaries]])
- A sandbox covers the process it launches and that process's descendants. A file a sandboxed command writes can later be read by an unsandboxed process, such as an editor-started formatter. ([[posts/how-codex-sandboxes-local-commands]], [[concepts/process-scoped-sandbox]])
- The weekly Sentry pipeline splits credentials by consumer. The workflow reads with an organization token limited to `event:read`, and Copilot's MCP server has its own token. Neither is a personal token. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[concepts/ambient-authority]])
- Copilot's Sentry connection is read-only and allowlisted. The post says not to add write-capable tools or Seer. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The pipeline fails closed. If selection, authentication, or deduplication fails, it creates no triage issue and starts no agent. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]], [[concepts/idempotent-task-creation]])
- For one CSV task, the post's smallest useful boundary is a copy of the file in a disposable guest, with no shared Mac directories, no personal account, and no unnecessary network route. ([[posts/running-a-bot-without-access-to-personal-files]])
- The post treats a read-and-send combination as the main route for injected instructions. Removing one connector does not close the route through an unrestricted shell or outbound network. ([[posts/running-a-bot-without-access-to-personal-files]], [[concepts/indirect-prompt-injection]])
- The software-factory tutorial runs the agent step read-only and runs the proposed tests in a network-disabled container. Publishing uses a separate GitHub App identity rather than the agent's credentials. ([[posts/software-factory-with-github-actions]])

## Tensions and open questions

> Maintainer note: The hype check counts isolated worktrees as a safe-execution control ([[posts/hype-check-on-loop-engineering]]). The worktree post says a worktree bounds checked-out files only, so it limits what a loop can write in the repository, not what it can reach. Both views are kept; [[concepts/isolation-boundaries]] lists the layers.

> Maintainer note: The post does not name a sandbox mechanism or product. Its references include vendor sandbox documentation (see [[sources/openai-codex-sandboxing]] and [[sources/anthropic-claude-code-sandboxing]]), but the body does not describe either.

## Related

- [[concepts/loop-engineering]]
- [[concepts/loop-failure-modes]]
- [[concepts/isolation-boundaries]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[posts/hype-check-on-loop-engineering]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/coordination-versus-containment]]
- [[concepts/permission-versus-sandbox]]
- [[concepts/ambient-authority]]
- [[concepts/untrusted-observability-data]]
- [[concepts/human-authorization-gate]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/indirect-prompt-injection]]
- [[posts/running-a-bot-without-access-to-personal-files]]
- [[posts/software-factory-with-github-actions]]
