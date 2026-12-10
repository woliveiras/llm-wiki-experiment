Cursor is an AI coding product with local agents that can use worktrees and cloud agents that run in remote machines.

## What it is

The post describes Cursor only through its agent isolation behavior. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Named among the subscriptions companies are said to replace, without further discussion. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Cursor local agents: documents `/worktree`, and its multi-agent interface can run agents in worktrees or on remote machines. ([[posts/why-git-worktrees-matter-coding-agents]])
- Cursor background/cloud agents clone the repository from GitHub, work on a separate branch, and run in an isolated remote Ubuntu machine. ([[posts/why-git-worktrees-matter-coding-agents]])
- Cursor's local Agent uses the local terminal with run modes, approvals, and optional OS sandboxing. "Run Everything" auto-runs tool calls without the run-mode sandbox or classifier, though separate browser, deletion, and external-file protections may still intervene; the classifier is not a security boundary. ([[posts/coding-agent-execution-boundaries]])
- Cursor Cloud Agent runs in a dedicated managed Firecracker microVM; runtime, snapshot, network, and secret-retention policies still define the boundary. See [[tools/firecracker]]. ([[posts/coding-agent-execution-boundaries]])
- Individual plans range from free to US$ 200 per month: Plus US$ 8, Premium US$ 30, Super US$ 100, Ultra US$ 200. Cursor models share a weekly pool; eligible third-party usage is charged separately. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- For teams it combines editor context, a project agent, cloud execution, browser artifacts, and integrations; worth testing where those surfaces remove handoff and review time. A screenshot of an old "US$ 20 Pro" plan is especially misleading. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Cursor's own CursorBench publishes scores and cost ranges for model and effort combinations but excludes review time and maintenance (no source given in the post). ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Named as an agent that can read files, run commands, use browsers, or call APIs depending on setup, so the same question applies: what can it reach when it makes a mistake? ([[posts/running-a-bot-without-access-to-personal-files]])

## Version-specific claims

- The multi-agent behavior is cited from the Cursor 3 changelog ("Cursor 3: New Cursor Interface"); the post checked documentation on August 16, 2026. ([[posts/why-git-worktrees-matter-coding-agents]])
- Run modes and the Firecracker Cloud Agent as documented on August 15, 2026. ([[posts/coding-agent-execution-boundaries]])

> Maintainer note: the worktree post describes Cursor's cloud agents as running in "an isolated remote Ubuntu machine"; the execution-boundaries post says a "dedicated managed Firecracker microVM." These may both be true (an Ubuntu guest in a microVM), but neither post says so, and they cite different Cursor pages.
- Prices, plans, and features as of the post's commercial cutoff, November 25, 2026; the post says to check them at checkout. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

> Maintainer note: the buying guide's feature matrix marks Cursor ❌ for CLI/terminal, hooks/skills/MCP, and subagents. No earlier post covers those features for Cursor, so there is no direct conflict, but the matrix may record only what this post mentions.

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
- [[concepts/cost-per-accepted-task]]
- [[sources/cursor-pricing]]
- [[sources/cursor-models-and-pricing]]
- [[sources/cursor-cloud-agent-capabilities]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[posts/running-a-bot-without-access-to-personal-files]]
