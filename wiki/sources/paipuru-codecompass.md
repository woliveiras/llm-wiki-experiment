Paipuru's 2026 arXiv preprint CodeCompass, on semantic vs structural navigation tools for coding agents.

## Reference

- Author or organization: Paipuru, T.
- Title: CodeCompass: Navigating the Navigation Paradox in Agentic Code Intelligence
- Venue or identifier as listed: arXiv preprint, arXiv:2602.20048
- Date as listed by the post: 2026
- URL as listed: <https://arxiv.org/abs/2602.20048>

## Cited by

- [[posts/how-to-build-a-reliable-coding-agent-harness]] — linked in the body next to the claims it supports and listed under References. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- [[posts/writing-code-coding-agents-can-navigate]] — linked in the body next to the claims it supports and listed under References. ([[posts/writing-code-coding-agents-can-navigate]])

## Used to support

- One FastAPI RealWorld app (about 3,500 lines), 30 tasks, Claude Sonnet 4.5 through Claude Code, three conditions; 258 of 270 planned trials completed. (Sections 4.1-4.5) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- BM25 led on semantic tasks and the graph tool on hidden dependencies; overall ACS 82.0%, 87.1%, 88.3%. (Sections 5.1, 5.2) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The graph tool was ignored in 58% of trials and in all structural tasks; moving a checklist to the prompt's end raised adoption to 100%. (Section 5.3) ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- The post notes the paper's discussion contains inconsistent rounded adoption figures and uses the result table's 58%/42% split. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

- Source of the term "Navigation Paradox" and the `BaseRepository.__init__` logger example; hidden-dependency final required-file coverage was 76.2% (vanilla), 78.2% (BM25), and 99.4% (graph). The post stresses this is coverage in one FastAPI repository, not correctness. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: no arXiv version or review status is listed.

Related wiki pages:

- [[concepts/repository-navigation]]
- [[concepts/executable-controls]]
- [[tools/claude-code]]
- [[concepts/hidden-dependency]]
- [[posts/writing-code-coding-agents-can-navigate]]
