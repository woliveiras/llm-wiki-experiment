An agent harness is the operating context that makes a coding agent useful inside a specific repository.

## Definition

The environment around an agent in a real project: repo instructions, coding conventions, test commands, permissions, skills, MCP servers, hooks, and review rules. It cuts repeated explanation and makes good behavior more likely across sessions. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- The author's own harness includes project instructions, AGENTS.md, skills, hooks, custom agents, commands, review checklists, and verification steps. ([[posts/hype-check-on-loop-engineering]])
- A harness teaches an agent how to work in a repository. A loop decides when and why to invoke that harness. ([[posts/hype-check-on-loop-engineering]])
- When a loop fails the same way repeatedly, the fix is usually a better harness, a smaller task boundary, a stronger verifier, or a clearer stop condition, not a better model. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: the post puts context (AGENTS.md, docs, logs, prior attempts) under "the harness" in its loop anatomy, which overlaps with [[concepts/context-engineering]]. It does not separate the two.

## Related

- [[concepts/agentic-workflow]]
- [[concepts/loop-engineering]]
- [[concepts/context-engineering]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[sources/openai-codex-agent-skills]]
- [[sources/openai-codex-hooks]]
- [[sources/claude-code-hooks-guide]]
