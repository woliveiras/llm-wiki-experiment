Claude Code is Anthropic's coding agent product, which the post names only as the environment for two cited studies.

## What it is

Anthropic's coding agent. The post does not describe its internals and uses it only as the harness for two studies. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- A cleanliness study used Claude Sonnet 4.6 in Claude Code, with 660 trials. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[posts/writing-code-coding-agents-can-navigate]], [[sources/trivedi-code-cleanliness-2026]])
- The CodeCompass study used Claude Sonnet 4.5 through Claude Code, with vanilla, BM25, and graph conditions. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/paipuru-codecompass-2026]])

## Version-specific claims

- Claude Sonnet 4.6 in Claude Code, from the cleanliness study (arXiv:2605.20049, 2026, as listed by the post). The pass-rate and token results are specific to this model and harness.
- Claude Sonnet 4.5 through Claude Code, from CodeCompass (arXiv:2602.20048, 2026, as listed by the post). The graph-adoption figures are specific to this model.

> Maintainer note: The post does not give Claude Code version numbers. The model versions above are the ones the cited studies used.

## Related

- [[tools/openhands]]
- [[tools/mini-swe-agent]]
- [[sources/anthropic-claude-code-hooks]]
- [[sources/anthropic-claude-code-goal]]
- [[sources/anthropic-claude-code-sandboxing]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
