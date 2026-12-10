Repository navigation is how an agent discovers the files and connections a change touches, through names, search, retrieval, and structural tools.

## Definition

Agents see a repository through files, names, imports, search results, tool outputs, and the context the harness assembles. The post calls the harness's job here providing a "map": did the agent discover the complete change surface? ([[posts/how-to-build-a-reliable-coding-agent-harness]])

## What the blog says

- In a minimal-pair study with Claude Sonnet 4.6, cleaner code changed the route but not correctness: pass rates were 91.3% (cleaner) vs 92.1% (messier), while input tokens fell 7.1% and file revisitations 33.8%. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Topology changed the effect: on 14 multi-module tasks cleaner code cut revisitations 50.8% but lowered pass rate 2.6 points; on 13 cognitive-hotspot tasks files read rose 11.2%. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Semantically named helpers gave precise grep targets in one case study; helper extraction that left focal complexity in place raised input tokens 8% in another. Meaningful boundaries help, while moving complexity without improving discoverability can add surface area. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Obfuscating identifiers dropped GPT-4o's ClassEval summarization rubric score from 87.3% to 58.7%. The post reads this as identifiers carrying intent for some models, not as models understanding code only through names. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Semantic retrieval asks which files resemble the task; structural navigation asks which files connect to the changed code. In CodeCompass, BM25 led on semantic tasks (100% ACS) and a graph tool led on hidden dependencies (99.4% ACS). ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A production harness should combine symbol search, grep, lexical or embedding retrieval, and structural relations such as imports, calls, inheritance, routes, events, schemas, and public contracts. CodeCompass evaluated only imports, inheritance, and instantiation; the rest are engineering extensions. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- "More context is not the same as a better map." ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Proposed navigation metrics: required-file recall, dependency coverage, precision of inspected files, time to first relevant file, hidden dependencies found, edits outside the impact map. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- A companion post treats the repository itself as "an interface the agent has to navigate" and describes a discover, map, edit, recheck trajectory. ([[posts/writing-code-coding-agents-can-navigate]])
- Capacity and discovery are different problems: a file that fits in context contributes nothing if the agent never has a reason to open it. ([[posts/writing-code-coding-agents-can-navigate]])
- The same cleanliness study, reported with more metrics: on cleaner code output tokens fell 8.5%, reasoning characters 11.1%, and messages 7.0%, alongside the 7.1% input-token and 33.8% revisitation drops. ([[posts/writing-code-coding-agents-can-navigate]])
- Names are the retrieval interface; use stable domain and behavior vocabulary across implementation, tests, configuration, and docs so one search reveals a coherent path. The post calls the link from names to lower navigation cost its own engineering inference. ([[posts/writing-code-coding-agents-can-navigate]])
- Navigability is "a cost-and-navigation lever, not a correctness guarantee." ([[posts/writing-code-coding-agents-can-navigate]])
- Code-side responses: [[concepts/discoverable-boundary]], [[concepts/hidden-dependency]], and [[concepts/smallest-coherent-change]]. ([[posts/writing-code-coding-agents-can-navigate]])
- The worktree post cites SWE-agent's term agent-computer interface for the environment and tools through which a model navigates, edits, and executes software. ([[posts/why-git-worktrees-matter-coding-agents]])

## Tensions and open questions

- The post flags revisitation as a behavioral proxy; reduced uncertainty is only a plausible interpretation. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Architectural Coverage Score measures files accessed, not implementation correctness. ([[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: this sits close to [[concepts/context-engineering]], which [[posts/hype-check-on-loop-engineering]] frames as choosing what information the agent receives. This post shifts the emphasis from amount of context to structure ("map").
- The identifier study tested summarization and execution prediction, not repository search or the naming rules the companion post proposes. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: [[posts/how-to-build-a-reliable-coding-agent-harness]] approaches navigation from the harness side (retrieval and graph tools); [[posts/writing-code-coding-agents-can-navigate]] approaches it from the code side (names, boundaries, wiring). The posts call themselves companions and agree on the evidence.

## Related

- [[concepts/agent-harness]]
- [[concepts/context-engineering]]
- [[concepts/executable-controls]]
- [[concepts/harness-evaluation]]
- [[sources/trivedi-code-cleanliness]]
- [[sources/le-when-names-disappear]]
- [[sources/paipuru-codecompass]]
- [[concepts/discoverable-boundary]]
- [[concepts/hidden-dependency]]
- [[concepts/smallest-coherent-change]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[sources/yang-swe-agent]]
- [[posts/why-git-worktrees-matter-coding-agents]]
