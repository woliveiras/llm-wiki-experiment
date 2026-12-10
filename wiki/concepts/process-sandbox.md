A process sandbox restricts what an agent's commands can reach on the filesystem and the network.

## Definition

OS-level restriction of a coding agent's shell, so a misled or compromised process cannot freely delete files, read secrets, install packages, or send data out. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Sandboxing is the second safety boundary for loops, after worktrees. An agent with shell access can do roughly what you can do from a terminal. ([[posts/hype-check-on-loop-engineering]])
- Filesystem isolation without network isolation is incomplete because data can still leave. Network isolation without filesystem isolation is incomplete because local secrets can still be read. ([[posts/hype-check-on-loop-engineering]])
- Agent autonomy should expand only after the environment is constrained. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: the post cites Codex and Anthropic sandboxing documentation but does not describe how either product implements sandboxing.

## Related

- [[concepts/worktree-isolation]]
- [[concepts/least-privilege-credentials]]
- [[concepts/prompt-injection]]
- [[tools/codex]]
- [[tools/claude-code]]
- [[sources/openai-codex-sandbox]]
- [[sources/anthropic-claude-code-sandboxing]]
