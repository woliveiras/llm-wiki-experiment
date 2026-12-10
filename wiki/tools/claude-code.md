Claude Code is Anthropic's coding agent, cited for goal mode, hooks, sandboxing, and worktree-isolated parallel sessions, and used as the agent environment in two studies the harness post cites.

## What it is

The post does not describe Claude Code directly. It cites Anthropic documentation on working toward a goal and on hooks, plus an October 2025 engineering post on sandboxing. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Goal mode and hooks appear among the practices loop engineering matured through. The body does not attribute them to a specific product. ([[posts/hype-check-on-loop-engineering]])

- Mentioned in passing: could the author debug a system during an incident while Claude Code is offline? ([[posts/your-code-looks-professional-can-you-explain-it]])
- The post lists "Codex, Claude, Pi, and OpenCode" as adding internal architecture and failure modes; the harness determines what they see and do. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The code cleanliness study ran Claude Sonnet 4.6 in Claude Code; CodeCompass ran Claude Sonnet 4.5 through Claude Code. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The navigable-code post describes the cleanliness study's 660 trials as Claude Code runs with Claude Sonnet 4.6. ([[posts/writing-code-coding-agents-can-navigate]])
- Named among subscriptions companies are said to replace; the platform post finds no public evidence of companies canceling every Claude Code subscription. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Reuters reported (one unnamed source) that Alibaba prohibited Claude Code for work in favor of [[tools/qoder]], citing scrutiny of mechanisms that inspected China-linked environment signals. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- Infralovers configured Claude Sonnet 4.5 (Anthropic API) as fallback behind a shared local server. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- The CLI provides `--worktree`; desktop documentation describes parallel local sessions with automatic worktree isolation, and the parallel-agent docs treat worktrees as separate local checkouts. ([[posts/why-git-worktrees-matter-coding-agents]])
- Claude Code local runs on the machine with permissions and optional OS sandboxing for Bash on supported platforms. Native Windows sandboxing is unsupported; if the sandbox fails to start, it warns and runs unsandboxed by default unless `sandbox.failIfUnavailable` is enabled; unsandboxed retry is separate policy. ([[posts/coding-agent-execution-boundaries]])
- Claude Code on the web is a research preview running an Anthropic-managed isolated VM per session, or organization-managed infrastructure whose isolation is the organization's responsibility; connected account scope still matters. ([[posts/coding-agent-execution-boundaries]])
- The buying guide lists a US$ 20 Pro plan and US$ 100 and US$ 200 plans; Claude Code combines terminal, IDE, app, hooks, skills, subagents, MCP, and isolated cloud environments. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Strongest "as a whole workflow"; Claude usage and API credits may have separate rules, windows, and limits, which belong in price per task only if they are part of the actual workflow. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Spotify reported a 90% reduction in bulk-context token reads with a Claude Code worker, which also consumed inference and could miss concurrency problems (no source given in the post). ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])
- Named as an agent that can read files, run commands, use browsers, or call APIs depending on setup, so the same question applies: what can it reach when it makes a mistake? ([[posts/running-a-bot-without-access-to-personal-files]])

## Version-specific claims

- No version given. The cited goal and hooks docs are undated in the post. The sandboxing post is listed as October 2025. ([[posts/hype-check-on-loop-engineering]])
- Studies cited in 2026 used Claude Sonnet 4.6 (cleanliness study) and Claude Sonnet 4.5 (CodeCompass) inside Claude Code; no Claude Code version is given. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Alibaba report dated July 3, 2026. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]])
- `--worktree` and desktop worktree isolation as documented on August 16, 2026, when the worktree post's author checked. ([[posts/why-git-worktrees-matter-coding-agents]])

> Maintainer note: the post writes "Claude," not "Claude Code," in that list, so it may mean the model rather than this tool.
- Local sandboxing defaults, the `sandbox.failIfUnavailable` setting, and the web research-preview status as documented on August 15, 2026. ([[posts/coding-agent-execution-boundaries]])
- Prices, plans, and features as of the post's commercial cutoff, November 25, 2026; the post says to check them at checkout. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]])

> Maintainer note: the buying guide's feature matrix marks Claude Code ❌ for team plans; the body does not discuss Claude Code team plans either way.

## Related

- [[tools/codex]]
- [[tools/github-copilot]]
- [[concepts/agent-harness]]
- [[concepts/process-sandbox]]
- [[sources/claude-code-goal]]
- [[sources/claude-code-hooks-guide]]
- [[sources/anthropic-claude-code-sandboxing]]
- [[sources/trivedi-code-cleanliness]]
- [[sources/paipuru-codecompass]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[tools/qoder]]
- [[sources/reuters-alibaba-claude-code]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[concepts/worktree-isolation]]
- [[sources/claude-code-cli-reference]]
- [[sources/claude-code-run-agents-in-parallel]]
- [[sources/claude-code-desktop]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/approval-policy]]
- [[sources/claude-code-sandboxing-docs]]
- [[sources/claude-code-permissions]]
- [[sources/claude-code-devcontainer]]
- [[sources/claude-code-on-the-web]]
- [[posts/coding-agent-execution-boundaries]]
- [[concepts/cost-per-accepted-task]]
- [[sources/anthropic-claude-pricing]]
- [[sources/claude-code-features-overview]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[posts/running-a-bot-without-access-to-personal-files]]
