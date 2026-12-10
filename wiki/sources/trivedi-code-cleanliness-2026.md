arXiv preprint by Trivedi and Schmitt (2026) on how code cleanliness changes coding-agent behavior in matched repository pairs.

## Reference

- Authors: Trivedi, P., & Schmitt, O.
- Title: _Does Code Cleanliness Affect Coding Agents? A Controlled Minimal-Pair Study_
- Venue and status: arXiv preprint, as the post lists it. No version or peer-review status listed.
- Identifier: arXiv:2605.20049, https://arxiv.org/abs/2605.20049
- Date: 2026 (as listed by the post). Exact submission date not listed.
- Verified against the arXiv record: no. The operation did not fetch the web.

## Cited by

- [[posts/how-to-build-a-reliable-coding-agent-harness]] (body and References)
- [[posts/writing-code-coding-agents-can-navigate]] (body and References)

## Used to support

- Pass rate barely changed (91.3% cleaner against 92.1% messier) while the navigation footprint changed, including a 33.8% fall in file revisitations. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Topology changed the effect: cleaner code reduced revisitations on multi-module tasks but not pass rate. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Token cost varied widely across repeated runs of the same task. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Study design: six repository pairs, 33 tasks run ten times per side, Claude Sonnet 4.6 in Claude Code. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- On 14 multi-module tasks, cleaner variants used 10.7% fewer input tokens and 50.8% fewer revisits. On 13 cognitive-hotspot tasks, distinct files read rose 11.2% and input tokens rose 1.8%. ([[posts/writing-code-coding-agents-can-navigate]])
- Two case studies, a bytecode-disassembly task and a cluster job-limit task, are reported by the navigable-code post. This wiki has not checked whether they come from this study. ([[posts/writing-code-coding-agents-can-navigate]])