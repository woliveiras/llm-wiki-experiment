Cursor is an AI coding product with local agents that can use worktrees and cloud agents that run in remote machines.

## What it is

The post describes Cursor only through its agent isolation behavior. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Named among the subscriptions companies are said to replace, without further discussion. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Cursor local agents: documents `/worktree`, and its multi-agent interface can run agents in worktrees or on remote machines. ([[posts/why-git-worktrees-matter-coding-agents]])
- Cursor background/cloud agents clone the repository from GitHub, work on a separate branch, and run in an isolated remote Ubuntu machine. ([[posts/why-git-worktrees-matter-coding-agents]])
- Cursor's local Agent uses the local terminal with run modes, approvals, and optional OS sandboxing. "Run Everything" auto-runs tool calls without the run-mode sandbox or classifier, though separate browser, deletion, and external-file protections may still intervene; the classifier is not a security boundary. ([[posts/coding-agent-execution-boundaries]])
- Cursor Cloud Agent runs in a dedicated managed Firecracker microVM; runtime, snapshot, network, and secret-retention policies still define the boundary. See [[tools/firecracker]]. ([[posts/coding-agent-execution-boundaries]])

## Version-specific claims

- The multi-agent behavior is cited from the Cursor 3 changelog ("Cursor 3: New Cursor Interface"); the post checked documentation on August 16, 2026. ([[posts/why-git-worktrees-matter-coding-agents]])
- Run modes and the Firecracker Cloud Agent as documented on August 15, 2026. ([[posts/coding-agent-execution-boundaries]])

> Maintainer note: the worktree post describes Cursor's cloud agents as running in "an isolated remote Ubuntu machine"; the execution-boundaries post says a "dedicated managed Firecracker microVM." These may both be true (an Ubuntu guest in a microVM), but neither post says so, and they cite different Cursor pages.

## Related

- [[concepts/worktree-isolation]]
- [[concepts/isolation-boundaries]]
- [[sources/cursor-3-changelog]]
- [[sources/cursor-background-agents]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[tools/firecracker]]
- [[concepts/approval-policy]]
- [[sources/cursor-agent-run-modes]]
- [[sources/cursor-cloud-agent-security]]
- [[posts/coding-agent-execution-boundaries]]
