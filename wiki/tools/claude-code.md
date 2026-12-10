Claude Code is Anthropic's coding agent product, which the post names only as the environment for two cited studies.

## What it is

Anthropic's coding agent. The post does not describe its internals and uses it only as the harness for two studies. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- A cleanliness study used Claude Sonnet 4.6 in Claude Code, with 660 trials. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[posts/writing-code-coding-agents-can-navigate]], [[sources/trivedi-code-cleanliness-2026]])
- The CodeCompass study used Claude Sonnet 4.5 through Claude Code, with vanilla, BM25, and graph conditions. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/paipuru-codecompass-2026]])
- Reuters reported that Alibaba barred employees from using Claude Code for work and directed them to Qoder, citing one unnamed source. The report linked the decision to scrutiny of Claude Code's inspection of environment signals. ([[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]), [[sources/reuters-alibaba-claude-code-ban-2026]], [[tools/qoder]]

## Version-specific claims

- Claude Sonnet 4.6 in Claude Code, from the cleanliness study (arXiv:2605.20049, 2026, as listed by the post). The pass-rate and token results are specific to this model and harness.
- Claude Sonnet 4.5 through Claude Code, from CodeCompass (arXiv:2602.20048, 2026, as listed by the post). The graph-adoption figures are specific to this model.
- The Alibaba restriction is dated July 3, 2026 in the post. It is a reported decision from one unnamed source, not a version-specific product claim.

> Maintainer note: The post does not give Claude Code version numbers. The model versions above are the ones the cited studies used.

## Related

- [[tools/openhands]]
- [[tools/mini-swe-agent]]
- [[tools/qoder]]
- [[posts/how-companies-are-replacing-ai-coding-subscriptions-with-internal-developer-platforms]]
- [[sources/anthropic-claude-code-hooks]]
- [[sources/anthropic-claude-code-goal]]
- [[sources/anthropic-claude-code-sandboxing]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
