Cursor is a coding-agent product that the post cites for local agents in worktrees and for cloud background agents in isolated remote machines.

## What it is

A coding-agent product named in the post for two modes: local agents, which can use worktrees, and cloud or background agents, which run on a remote machine. The post describes only these modes. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- Cursor documents a `/worktree` command for local agents. Its multi-agent interface can run agents in worktrees or on remote machines. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/cursor-3-changelog]])
- Cursor's background agents clone the repository, work on a separate branch, and run in an isolated remote machine. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/cursor-background-agents]])
- The post places Cursor's local worktrees and its remote machines in different isolation categories, as its product table does. ([[posts/why-git-worktrees-matter-coding-agents]])

- Cursor's local Agent uses the local terminal with run modes, approvals, and optional OS sandboxing. "Run Everything" auto-runs tool calls without the run-mode sandbox or classifier, though separate browser, deletion, and external-file protections may still intervene. ([[posts/coding-agent-execution-boundaries]], [[sources/cursor-run-modes-docs]])
- Cursor Cloud Agent runs in a dedicated managed Firecracker microVM. Runtime, snapshot, network, and secret-retention policies still define the effective boundary. ([[posts/coding-agent-execution-boundaries]], [[sources/cursor-cloud-agent-security]])
- The cost post gives Cursor's individual plans from free to US$ 200 per month: Plus US$ 8, Premium US$ 30, Super US$ 100, and Ultra US$ 200. Models use a shared weekly pool, and third-party eligible usage is charged separately. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]], [[sources/cursor-pricing]], [[sources/cursor-models-and-pricing]])
- For teams, the cost post credits Cursor with editor context, a project agent, cloud execution, browser artifacts, and integrations. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]], [[sources/cursor-cloud-agent-capabilities]])
- The post names Cursor among agents that can read files, run commands, use browsers, or call APIs, depending on setup. It does not check Cursor's current defaults. ([[posts/running-a-bot-without-access-to-personal-files]])

## Version-specific claims

- Plan prices are as the cost post documented them on November 25, 2026. Not verified. The post warns that a screenshot of an old "US$ 20 Pro" plan can mislead; the wiki has no record of that plan.

- The run-mode and Cloud Agent bullets above are the post's reading of Cursor documentation as checked on August 15, 2026.
- The multi-agent interface comes from the Cursor 3 changelog. The post does not give the release date. The worktree and background-agent descriptions are as the post documented them on August 16, 2026. Not verified; the web was not fetched.

> Maintainer note: Behavior in Cursor's product docs may have changed. The post gives no version number for the local `/worktree` command.

## Related

- [[posts/coding-agent-execution-boundaries]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[tools/github-copilot]]
- [[tools/git]]
- [[concepts/isolation-boundaries]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[posts/running-a-bot-without-access-to-personal-files]]

