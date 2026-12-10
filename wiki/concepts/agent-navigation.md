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

## Tensions and open questions

> Maintainer note: CodeCompass covered one FastAPI application of about 3,500 lines and 40 source files, with 30 tasks. Its navigation results come from one repository and measure file access, not correctness.

> Maintainer note: The post says more context is not the same as a better map. That is the post's inference from the cited results.

## Related

- [[concepts/executable-controls]]
- [[concepts/longitudinal-erosion]]
- [[concepts/trajectory-telemetry]]
- [[concepts/harness-engineering]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
