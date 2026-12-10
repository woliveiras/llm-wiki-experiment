Agent navigation is how a coding agent finds the complete set of files, symbols, and dependencies a change touches, and how the repository's structure and names help or hinder that search.

## Definition

The quality of the interface through which an agent sees a repository: files, names, imports, search results, tool outputs, and the context the harness assembles. The post's test is whether the agent discovered the complete change surface. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- Cleaner code changed the path, not the pass rate. Across 33 tasks run ten times on each side, pass rate was 91.3% on cleaner code and 92.1% on messier code, while file revisitations fell 33.8%. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/trivedi-code-cleanliness-2026]])
- Topology changed the effect. On 14 multi-module tasks, cleaner code reduced pass rate by 2.6 points and revisitations by 50.8%. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Helper extraction can add surface area. In one case the focal complexity stayed in place and input tokens rose 8%. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Semantically named helpers gave agents precise grep targets. In one replacement, input tokens fell 35% and opened files fell 25%. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Identifiers carry intent. In the cited obfuscation study, GPT-4o's ClassEval summarization rubric score fell from 87.3% to 58.7%, with effects that varied by model, task, and benchmark. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/le-when-names-disappear-2025]])
- Retrieval and structure answer different questions. In CodeCompass, BM25 led on semantic tasks (100.0% ACS against 90.0% for vanilla), while the graph led on hidden dependencies (99.4% against 76.2%). ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[sources/paipuru-codecompass-2026]])
- A production harness should combine more signals than CodeCompass tested. The post lists routes, events, configuration keys, schemas, ownership boundaries, and public contracts as engineering extensions. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Navigable code is a cost lever, not a correctness guarantee. The post says the narrow claim still needs specifications, tests, review, and a harness that can reject bad patches. ([[posts/writing-code-coding-agents-can-navigate]])
- A searchable name must match its boundary. The post prefers a plain name on a clear responsibility over a searchable name on a mixed one. ([[posts/writing-code-coding-agents-can-navigate]])
- Vocabulary should match across implementation, tests, configuration, and documentation, so one search reveals one coherent path. ([[posts/writing-code-coding-agents-can-navigate]])
- Extract a boundary when it creates a discoverable concept, not to reduce line count. The post lists five questions to answer before a split. ([[posts/writing-code-coding-agents-can-navigate]])
- Hidden structural dependencies are a separate limit that naming cannot solve. The post's code-level responses are explicit wiring and composition roots. ([[posts/writing-code-coding-agents-can-navigate]], [[concepts/hidden-dependencies]])
- A navigability review asks which route the next change will take and must cite exact files and symbols. The post says a reviewer shares the implementer's blind spots by default. ([[posts/writing-code-coding-agents-can-navigate]], [[concepts/independent-oracle]])
- Track navigation signals across repeated changes: revisits, distinct files read, tokens before the first relevant edit, hotspot growth, and unrelated files changed. ([[posts/writing-code-coding-agents-can-navigate]], [[concepts/trajectory-telemetry]])

## Tensions and open questions

> Maintainer note: The navigable-code post applies the cleanliness and identifier studies to coding rules. Those rules, and the signal table, are its own inference. Its two case studies also appear in the companion post, and this wiki has not checked which study they come from. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: CodeCompass covered one FastAPI application of about 3,500 lines and 40 source files, with 30 tasks. Its navigation results come from one repository and measure file access, not correctness.

> Maintainer note: The post says more context is not the same as a better map. That is the post's inference from the cited results.

## Related

- [[concepts/executable-controls]]
- [[concepts/longitudinal-erosion]]
- [[concepts/trajectory-telemetry]]
- [[concepts/harness-engineering]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[concepts/hidden-dependencies]]
