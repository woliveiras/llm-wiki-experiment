arXiv preprint by Paipuru (2026) that measures how often a coding agent uses a graph navigation tool versus semantic and lexical search.

## Reference

- Author: Paipuru, T.
- Title: _CodeCompass: Navigating the Navigation Paradox in Agentic Code Intelligence_
- Venue and status: arXiv preprint, as the post lists it. No version or peer-review status listed.
- Identifier: arXiv:2602.20048, https://arxiv.org/abs/2602.20048
- Date: 2026 (as listed by the post). Exact submission date not listed.
- Verified against the arXiv record: no. The operation did not fetch the web.

## Cited by

- [[posts/how-to-build-a-reliable-coding-agent-harness]] (body and References)
- [[posts/writing-code-coding-agents-can-navigate]] (body and References)

## Used to support

- Tool availability did not ensure use: the graph was invoked in 37 of 88 graph-enabled trials. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Adoption varied by task type, with 0% on structural tasks even under an explicit instruction. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Semantic retrieval (BM25) and structural graph navigation led on different task types. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Study design: one FastAPI application of about 3,500 lines, 30 tasks, Claude Sonnet 4.5 through Claude Code. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- On hidden-dependency tasks, required-file coverage (ACS) was 76.2% for vanilla navigation, 78.2% for BM25, and 99.4% for graph navigation, in one FastAPI repository. The navigable-code post uses this as the Navigation Paradox. ([[posts/writing-code-coding-agents-can-navigate]])
- The paradox example: a logger parameter on `BaseRepository.__init__` also requires a file that instantiates repositories through `get_repository()`, which shares no words with the task. ([[posts/writing-code-coding-agents-can-navigate]])