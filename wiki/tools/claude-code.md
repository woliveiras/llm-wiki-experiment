Claude Code is Anthropic's coding agent, cited for goal mode, hooks, and sandboxing, and used as the agent environment in two studies the harness post cites.

## What it is

The post does not describe Claude Code directly. It cites Anthropic documentation on working toward a goal and on hooks, plus an October 2025 engineering post on sandboxing. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Goal mode and hooks appear among the practices loop engineering matured through. The body does not attribute them to a specific product. ([[posts/hype-check-on-loop-engineering]])

- Mentioned in passing: could the author debug a system during an incident while Claude Code is offline? ([[posts/your-code-looks-professional-can-you-explain-it]])
- The post lists "Codex, Claude, Pi, and OpenCode" as adding internal architecture and failure modes; the harness determines what they see and do. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The code cleanliness study ran Claude Sonnet 4.6 in Claude Code; CodeCompass ran Claude Sonnet 4.5 through Claude Code. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The navigable-code post describes the cleanliness study's 660 trials as Claude Code runs with Claude Sonnet 4.6. ([[posts/writing-code-coding-agents-can-navigate]])

## Version-specific claims

- No version given. The cited goal and hooks docs are undated in the post. The sandboxing post is listed as October 2025. ([[posts/hype-check-on-loop-engineering]])
- Studies cited in 2026 used Claude Sonnet 4.6 (cleanliness study) and Claude Sonnet 4.5 (CodeCompass) inside Claude Code; no Claude Code version is given. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: the post writes "Claude," not "Claude Code," in that list, so it may mean the model rather than this tool.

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
