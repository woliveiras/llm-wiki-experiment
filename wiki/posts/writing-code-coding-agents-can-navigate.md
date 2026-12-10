A guide (2026-08-05), titled "How to Write Navigable Code for Coding Agents," that turns evidence on names, boundaries, hidden dependencies, and erosion into coding and review rules.

## Claim

A repository is an interface a coding agent has to navigate, and clear names, meaningful boundaries, and visible dependencies can shorten the route. The evidence does not show that cleaner code makes agents more correct; it shows lower tokens and fewer file revisits. The post's narrow claim: navigability is "a cost-and-navigation lever, not a correctness guarantee." ([[posts/writing-code-coding-agents-can-navigate]])

## Key points

- Presents itself as the code-side companion to the harness post, which covers the system around the model. ([[posts/writing-code-coding-agents-can-navigate]])
- Describes a simplified agent trajectory: discover, map, edit, recheck. A five-line patch can require reading twenty files because the agent does not know which five matter. See [[concepts/repository-navigation]]. ([[posts/writing-code-coding-agents-can-navigate]])
- Capacity and discovery are different problems: a file that fits in context contributes nothing if the agent never opens it. See [[concepts/context-engineering]]. ([[posts/writing-code-coding-agents-can-navigate]])
- Cleaner vs messier minimal pairs: pass rates 91.3% vs 92.1%, while input tokens fell 7.1%, output tokens 8.5%, reasoning characters 11.1%, messages 7.0%, and file revisitations 33.8% on cleaner code. ([[posts/writing-code-coding-agents-can-navigate]])
- Agentic tasks used roughly 1,000 times more tokens than code reasoning and chat, and same-task runs varied up to 30 times; the post uses this to argue avoidable navigation is worth removing, not that navigable code removes variance. ([[posts/writing-code-coding-agents-can-navigate]])
- Names are the retrieval interface: "use stable domain and behavior vocabulary where someone is likely to search for it," consistently across code, tests, config, and docs. Identifier obfuscation lowered GPT-4o's ClassEval summarization score from 87.3 to 58.7; the post flags that this tested summarization, not search. ([[posts/writing-code-coding-agents-can-navigate]])
- Extraction can help or scatter; extract a boundary when it creates a discoverable concept, not because a function is long. See [[concepts/discoverable-boundary]]. ([[posts/writing-code-coding-agents-can-navigate]])
- Some dependencies share no vocabulary with the task (the "Navigation Paradox"); make composition and registration points explicit and searchable and add signposts at wiring points. See [[concepts/hidden-dependency]]. ([[posts/writing-code-coding-agents-can-navigate]])
- Agents erode structure over repeated changes, and a one-time "write clean code" prompt did not stop the measured drift, so navigability guidance must recur. See [[concepts/structural-erosion]]. ([[posts/writing-code-coding-agents-can-navigate]])
- Five practices, presented as engineering hypotheses no study evaluated as a bundle: navigability rules in AGENTS.md, wiring as a search surface, a separate navigability review pass, the [[concepts/smallest-coherent-change]], and observing navigation signals over a series of changes. ([[posts/writing-code-coding-agents-can-navigate]])
- A reviewer agent may share the implementer's blind spots, so it is not an independent oracle by default. See [[concepts/independent-test-oracle]]. ([[posts/writing-code-coding-agents-can-navigate]])
- Proposes trend signals (files revisited, distinct files read, time or tokens before first relevant edit, hotspot growth, unrelated files changed), each with a caveat, and warns against uncalibrated thresholds. See [[concepts/trajectory-observability]]. ([[posts/writing-code-coding-agents-can-navigate]])
- Ends with five limits of the evidence, including that the cleanliness study used one model and harness and CodeCompass one FastAPI repository. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: the post cites the same five studies as [[posts/how-to-build-a-reliable-coding-agent-harness]] (a subset of its nine) and repeats several of its figures, sometimes with added detail. No figure contradicts the harness post page.

> Maintainer note: the post says a focused navigability review works better than a broad prompt "in my experience." That is the author's reported experience, not a cited measurement.

## Concepts and tools

- [[concepts/repository-navigation]]
- [[concepts/discoverable-boundary]]
- [[concepts/hidden-dependency]]
- [[concepts/smallest-coherent-change]]
- [[concepts/structural-erosion]]
- [[concepts/trajectory-observability]]
- [[concepts/context-engineering]]
- [[concepts/independent-test-oracle]]
- [[concepts/agent-harness]]
- [[concepts/harness-evaluation]]
- [[tools/claude-code]]
- [[tools/swe-bench-verified]]

## External sources cited

- [[sources/trivedi-code-cleanliness]]
- [[sources/le-when-names-disappear]]
- [[sources/paipuru-codecompass]]
- [[sources/orlanski-slopcodebench]]
- [[sources/bai-ai-agents-spend-money]]

## Related posts

- [[posts/how-to-build-a-reliable-coding-agent-harness]] — linked three times as the companion article on the system around the model, including harness-level impact analysis. ([[posts/writing-code-coding-agents-can-navigate]])
- [[posts/why-git-worktrees-matter-coding-agents]] — links this post as the article on how agents search for symbols; this post does not link back. ([[posts/why-git-worktrees-matter-coding-agents]])
- [[posts/turning-unknown-duplication-into-solid-architecture]] — not linked either way; it applies a near-identical "fewer facts for the caller" question to deduplication. ([[posts/turning-unknown-duplication-into-solid-architecture]])

> Maintainer note: this related-post link is maintainer-made.
