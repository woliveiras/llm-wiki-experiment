Trivedi and Schmitt's 2026 arXiv preprint, a controlled minimal-pair study of whether code cleanliness affects coding agents.

## Reference

- Author or organization: Trivedi, P., & Schmitt, O.
- Title: Does Code Cleanliness Affect Coding Agents? A Controlled Minimal-Pair Study
- Venue or identifier as listed: arXiv preprint, arXiv:2605.20049
- Date as listed by the post: 2026
- URL as listed: <https://arxiv.org/abs/2605.20049>

## Cited by

- [[posts/how-to-build-a-reliable-coding-agent-harness]] — linked in the body next to the claims it supports and listed under References. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- [[posts/writing-code-coding-agents-can-navigate]] — linked in the body next to the claims it supports and listed under References. ([[posts/writing-code-coding-agents-can-navigate]])

## Used to support

- Six repository pairs, 33 tasks, 660 Claude Sonnet 4.6 trials: pass rates 91.3% vs 92.1%, with lower tokens and 33.8% fewer revisitations on cleaner code. (Table 2, Section 4.1) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Topology changed the effect (multi-module vs cognitive-hotspot tasks). (Table 3, Section 4.2) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Two case studies on named helpers vs helper extraction. (Section 4.4) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Repeated runs varied about 2.5x in input tokens; cleaner-vs-messier token changes ranged from -47% to +44%. (Section 4.3) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Used SonarQube violations and cognitive complexity as proxies for clean code. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

- The companion post reuses the headline result with more metrics (output tokens -8.5%, reasoning characters -11.1%, messages -7.0%), the topology split (multi-module: 10.7% fewer input tokens, 50.8% fewer revisits; hotspot: 11.2% more files read, 1.8% more input tokens), and both case studies (35% fewer input tokens, 25% fewer files, 32% fewer turns vs 8% more input tokens). It describes the 660 trials as Claude Code runs with Claude Sonnet 4.6. ([[posts/writing-code-coding-agents-can-navigate]])
- Supports the post's narrow claim that navigability lowers operational footprint, not correctness. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: no arXiv version or review status is listed.

Related wiki pages:

- [[concepts/repository-navigation]]
- [[concepts/harness-evaluation]]
- [[concepts/structural-erosion]]
- [[tools/claude-code]]
- [[concepts/discoverable-boundary]]
- [[posts/writing-code-coding-agents-can-navigate]]
