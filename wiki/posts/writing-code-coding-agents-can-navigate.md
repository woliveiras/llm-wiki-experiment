A post arguing that navigable code cuts an agent's search and revisits without making it more correct, and turning names, boundaries, and dependency evidence into coding and review rules.

## Claim

Navigable code does not make coding agents more correct, but clear names, meaningful boundaries, and visible dependencies can shorten the route an agent takes to a change and reduce tokens and repeated file visits. The post treats the repository as an interface the agent must navigate and derives practical coding and review rules from the evidence. It says no cited study evaluated these practices as a complete package. ([[posts/writing-code-coding-agents-can-navigate]])

## Key points

- A task arrives in behavior language, and the agent must map it to implementation through filenames, identifiers, imports, call sites, tests, and search results. ([[posts/writing-code-coding-agents-can-navigate]])
- The trajectory has four steps: discover, map, edit, recheck. The post's example of a five-line patch that needs twenty files read is illustrative, not measured. ([[posts/writing-code-coding-agents-can-navigate]])
- Cleaner code changed the route, not the pass rate: 91.3% against 92.1%, with file revisitations down 33.8%. The post treats revisitation as a behavioral proxy, not a direct measure of confusion. ([[posts/writing-code-coding-agents-can-navigate]], [[sources/trivedi-code-cleanliness-2026]])
- The post states the narrow claim this way: "Navigability is a cost-and-navigation lever, not a correctness guarantee." Specifications, tests, review, and a harness that can reject bad patches are still required. ([[posts/writing-code-coding-agents-can-navigate]])
- Agentic tasks used roughly 1,000 times more tokens than code reasoning and chat, and runs on the same task varied by up to 30 times. ([[posts/writing-code-coding-agents-can-navigate]], [[sources/bai-token-consumption-agentic-coding-2026]])
- Identifiers carry intent. In the obfuscation study, GPT-4o's ClassEval summarization score fell from 87.3 to 58.7. The post's `normalizeSearchQuery` against `xfmQ2` example is illustrative. ([[posts/writing-code-coding-agents-can-navigate]], [[sources/le-when-names-disappear-2025]])
- Use stable domain and behavior vocabulary where someone is likely to search. A searchable name on a mixed responsibility is worse than a plain name on a clear one. ([[posts/writing-code-coding-agents-can-navigate]])
- Extract a boundary when it creates a discoverable concept, not to reduce line count. Cleaner variants on 14 multi-module tasks used 10.7% fewer input tokens and 50.8% fewer revisits. On 13 cognitive-hotspot tasks, distinct files read rose 11.2%. ([[posts/writing-code-coding-agents-can-navigate]], [[sources/trivedi-code-cleanliness-2026]])
- The post gives five questions to ask before splitting code, including whether the new unit owns a recognizable behavior and whether a caller needs fewer facts or just more jumps. ([[posts/writing-code-coding-agents-can-navigate]])
- Structural dependencies such as imports, inheritance, instantiation, and registration can share no vocabulary with the task. On hidden-dependency tasks in one FastAPI repository, required-file coverage was 76.2% for vanilla navigation, 78.2% for BM25, and 99.4% for graph navigation. ([[posts/writing-code-coding-agents-can-navigate]], [[sources/paipuru-codecompass-2026]], [[concepts/hidden-dependencies]])
- Make composition and registration points explicit and searchable: named factories, composition roots, and small signposts that name a durable symbol or owner. Avoid "update elsewhere" comments, which rot. ([[posts/writing-code-coding-agents-can-navigate]], [[concepts/hidden-dependencies]])
- Encode naming and boundary rules in project instructions. The post gives an AGENTS.md block covering naming, extraction, cohesion, caller tracing, signposts, and the smallest coherent change. ([[posts/writing-code-coding-agents-can-navigate]])
- Add a navigability review pass that asks for exact files and symbols and allows "no concrete issue." The post notes that a reviewer may share the implementation agent's blind spots. ([[posts/writing-code-coding-agents-can-navigate]], [[concepts/independent-oracle]])
- The smallest coherent change means all required behavior behind the right boundary, without adjacent cleanup or speculative abstraction. It is not the fewest changed lines. ([[posts/writing-code-coding-agents-can-navigate]])
- A one-time "write clean code" prompt did not stop the measured drift in SlopCodeBench, so navigability guidance must recur in instructions, review, and observation. ([[posts/writing-code-coding-agents-can-navigate]], [[sources/orlanski-slopcodebench-2026]])
- Watch navigation signals over a series of changes: revisits, distinct files read, tokens before the first relevant edit, hotspot growth, and unrelated files changed. The post warns against universal thresholds without calibration. ([[posts/writing-code-coding-agents-can-navigate]], [[concepts/trajectory-telemetry]])

## Concepts and tools

- [[concepts/agent-navigation]]
- [[concepts/hidden-dependencies]]
- [[concepts/longitudinal-erosion]]
- [[concepts/run-variance]]
- [[concepts/independent-oracle]] (the post's point that a reviewer is not an oracle by default)
- [[concepts/trajectory-telemetry]]
- [[concepts/harness-engineering]]
- [[tools/claude-code]] (named as the environment for the cleanliness study, Claude Sonnet 4.6)
- [[tools/fastapi]] (the repository in the CodeCompass study)

## External sources cited

- [[sources/bai-token-consumption-agentic-coding-2026]]
- [[sources/le-when-names-disappear-2025]]
- [[sources/orlanski-slopcodebench-2026]]
- [[sources/paipuru-codecompass-2026]]
- [[sources/trivedi-code-cleanliness-2026]]

## Related posts

- [[posts/how-to-build-a-reliable-coding-agent-harness]]. The companion article. That post covers the harness around the model; this one covers the code the agent navigates. The two share the cleanliness, identifier, CodeCompass, and SlopCodeBench evidence.
- [[posts/turning-unknown-duplication-into-solid-architecture]]. Applies the same boundary question to a duplication report: which clones share one responsibility and need one canonical owner, and which stay duplicated on purpose.

> Maintainer note: The twenty-file example, the `normalizeSearchQuery` and `xfmQ2` pair, the `BaseRepository` logger example, and the AGENTS.md and review-prompt blocks are the post's own illustrations or proposals. None is a measured result.

> Maintainer note: The post describes two case studies, a bytecode-disassembly task (35% fewer input tokens, 25% fewer files opened, 32% fewer turns) and a cluster job-limit task (input tokens up 8%). The companion post reports the same two cases. This wiki has not checked whether they come from the cited cleanliness study or from the authors' own runs.

> Maintainer note: The post gives the ClassEval scores as bare numbers (87.3 and 58.7) and does not name a unit. The companion post gives them as percentages. The wiki pages on agent navigation and the identifier source keep the companion's percent form. Not verified against the source paper.

> Maintainer note: The post's "smallest coherent change" rule, its five pre-split questions, and its navigation signal table are its own engineering inference. The post says no cited study tested them.

> Maintainer note: The frontmatter pubDate is 2026-08-05. The post names no versions beyond Claude Sonnet 4.6 in the cleanliness study. GPT-4o and ClassEval are named without pages. No arXiv record was checked, because the operation did not fetch the web.
