A discoverable boundary is an extracted unit that owns a concept a future task could name and search for, as opposed to a split made only to shorten code.

## Definition

The post's rule: "Extract a boundary when it creates a discoverable concept, not merely because a function is long." A good boundary compresses knowledge behind a name; a bad one redistributes the same complexity across more places. ([[posts/writing-code-coding-agents-can-navigate]])

## What the blog says

- "Make functions smaller" is not a sufficient rule: smaller units can create precise search targets or scatter one task without adding meaning. ([[posts/writing-code-coding-agents-can-navigate]])
- In the cleanliness study, 14 multi-module tasks used 10.7% fewer input tokens and had 50.8% fewer revisitations on cleaner code, while 13 cognitive-hotspot tasks read 11.2% more distinct files and used 1.8% more input tokens. ([[posts/writing-code-coding-agents-can-navigate]])
- In a Java bytecode-disassembly case study, replacing switch-based dispatch with thin dispatchers and about ten named helpers each cut input tokens 35%, files opened 25%, and turns 32%. The files were not meaningfully smaller; the helpers became grep targets. ([[posts/writing-code-coding-agents-can-navigate]])
- In a cluster job-limit case study, extraction left the focal logic in place and raised input tokens 8%, adding surface without improving the route. ([[posts/writing-code-coding-agents-can-navigate]])
- The harness post draws the same lesson from the same case studies: meaningful boundaries help, moving complexity without improving discoverability can add surface area. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Five questions replace a line-count threshold: does the unit own a recognizable behavior, would a task use words matching its name, can its contract be understood without reopening the origin, does it centralize or scatter related behavior, will callers need fewer facts or just more jumps? ([[posts/writing-code-coding-agents-can-navigate]])
- A searchable name on a mixed or misleading responsibility is worse than a plain one: retrieval reaches the symbol, but its boundary must match the concept it advertises. ([[posts/writing-code-coding-agents-can-navigate]])
- The clone-review post asks, before extracting a duplicated rule, whether the extraction reduces how many facts the caller needs to know, and rejects callback-heavy components that would replace duplication with coupling. See [[concepts/canonical-owner]]. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Tensions and open questions

- The case studies come from one study with one model and harness; the extraction questions are the author's engineering hypotheses, not tested rules. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: the harness post page reports that the multi-module tasks' pass rate fell 2.6 points; this post gives the token and revisit figures for the same split but not the pass-rate change. The two posts are consistent, but neither reports the full set alone.

> Maintainer note: "discoverable-boundary" is a maintainer-chosen page name built from the post's wording.
> Maintainer note: the clone-review post applies a close variant of this page's "fewer facts or just more jumps" question to deduplication, without referencing the navigable-code post. It adds a criterion this page lacks: shared code should have the same reason to change.

## Related

- [[concepts/repository-navigation]]
- [[concepts/smallest-coherent-change]]
- [[concepts/structural-erosion]]
- [[sources/trivedi-code-cleanliness]]
- [[concepts/canonical-owner]]
- [[concepts/intentional-duplication]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
