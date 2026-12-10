Claude Code is Anthropic's coding agent product, named as the environment for two cited studies and, in the worktree post, as a tool with worktree options.

## What it is

Anthropic's coding agent. The harness post does not describe its internals and uses it only as the harness for two studies. ([[posts/how-to-build-a-reliable-coding-agent-harness]]) The worktree post describes its worktree options. ([[posts/why-git-worktrees-matter-coding-agents]])

## What the blog says

- A cleanliness study used Claude Sonnet 4.6 in Claude Code, with 660 trials. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[posts/writing-code-coding-agents-can-navigate]], [[sources/trivedi-code-cleanliness-2026]])
- The CodeCompass study used Claude Sonnet 4.5 through Claude Code, with vanilla, BM25, and graph conditions. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/paipuru-codecompass-2026]])
- Reuters reported that Alibaba barred employees from using Claude Code for work and directed them to Qoder, citing one unnamed source. The report linked the decision to scrutiny of Claude Code's inspection of environment signals. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]), [[sources/reuters-alibaba-claude-code-ban-2026]], [[tools/qoder]]
- The CLI has a `--worktree` option. The desktop documentation describes parallel local sessions with automatic worktree isolation. The parallel-agent documentation treats worktrees as separate local checkouts. ([[posts/why-git-worktrees-matter-coding-agents]], [[sources/claude-code-cli-usage]], [[sources/claude-code-desktop]], [[sources/claude-code-parallel-agents]])

- Local Claude Code runs on the local machine under permissions, with optional OS sandboxing for Bash on supported platforms. Native Windows sandboxing is unsupported. ([[posts/coding-agent-execution-boundaries]], [[sources/claude-code-sandboxing-docs]])
- If the sandbox cannot start, Claude Code warns and runs unsandboxed by default, unless `sandbox.failIfUnavailable` is enabled. The post says an unsandboxed retry is a separate policy. ([[posts/coding-agent-execution-boundaries]], [[sources/claude-code-sandboxing-docs]])
- Claude Code on the web runs in an Anthropic-managed isolated VM per session, described as a research preview, or on organization-managed infrastructure. Connected account scope still matters. ([[posts/coding-agent-execution-boundaries]], [[sources/claude-code-on-the-web-docs]])
- The cost post describes Claude Code as combining terminal, IDE, app, hooks, skills, subagents, MCP, and isolated cloud environments. It lists Pro at US$ 20, and US$ 100 and US$ 200 plans for more usage, and says usage and API credits may follow separate rules. ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]], [[sources/anthropic-claude-plans-pricing]], [[sources/anthropic-claude-code-features-overview]])
- The post names Claude Code among agents that can read files, run commands, use browsers, or call APIs, depending on setup. It does not check Claude Code's current defaults. ([[posts/running-a-bot-without-access-to-personal-files]])

## Version-specific claims

- Plan prices and the feature list are as the cost post documented them on November 25, 2026. Not verified; the web was not fetched.

- The sandbox and web-VM bullets above reflect documentation checked on August 15, 2026, and the post describes the web VM as a research preview at that date.
- Claude Sonnet 4.6 in Claude Code, from the cleanliness study (arXiv:2605.20049, 2026, as listed by the post). The pass-rate and token results are specific to this model and harness.
- Claude Sonnet 4.5 through Claude Code, from CodeCompass (arXiv:2602.20048, 2026, as listed by the post). The graph-adoption figures are specific to this model.
- The Alibaba restriction is dated July 3, 2026 in the post. It is a reported decision from one unnamed source, not a version-specific product claim.

- Worktree and CLI behavior as the worktree post documented it on August 16, 2026. The post gives no version number. Not verified; the web was not fetched.

> Maintainer note: The post does not give Claude Code version numbers. The model versions above are the ones the cited studies used.

## Related

- [[posts/coding-agent-execution-boundaries]]
- [[tools/openhands]]
- [[tools/mini-swe-agent]]
- [[tools/qoder]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[sources/anthropic-claude-code-hooks]]
- [[sources/anthropic-claude-code-goal]]
- [[sources/anthropic-claude-code-sandboxing]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[posts/why-git-worktrees-matter-coding-agents]]
- [[concepts/isolation-boundaries]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[tools/antigravity]]
- [[posts/running-a-bot-without-access-to-personal-files]]

