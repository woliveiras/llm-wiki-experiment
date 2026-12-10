Hidden dependencies are structural relationships, such as imports, inheritance, instantiation, and registration, that a change must respect or update but that share little vocabulary with the task, so text search rarely reaches them.

## Definition

A dependency that a change requires but that a search for the task's words does not find. The post's example is a constructor change whose required edit sits in a file with no lexical overlap with the task. ([[posts/writing-code-coding-agents-can-navigate]])

## What the blog says

- Names support semantic discovery only when the task and the code share vocabulary. Structural links can share almost none, which the CodeCompass study calls the Navigation Paradox. ([[posts/writing-code-coding-agents-can-navigate]], [[sources/paipuru-codecompass-2026]])
- In the CodeCompass example, adding a logger parameter to `BaseRepository.__init__` also required `app/api/dependencies/database.py`, which instantiates repositories through `get_repository()`. ([[posts/writing-code-coding-agents-can-navigate]], [[sources/paipuru-codecompass-2026]])
- On hidden-dependency tasks in one FastAPI repository, required-file coverage (ACS) was 76.2% for vanilla navigation, 78.2% for BM25, and 99.4% for graph navigation over imports, inheritance, and instantiation. The post says this measures coverage, not implementation correctness. ([[posts/writing-code-coding-agents-can-navigate]], [[sources/paipuru-codecompass-2026]])
- At the harness level, use dependency graphs, call hierarchies, symbol references, and mandatory impact analysis. ([[posts/writing-code-coding-agents-can-navigate]], [[posts/how-to-build-a-reliable-coding-agent-harness]])
- In code, make composition and registration points explicit and searchable. Prefer named factories and composition roots over wiring hidden behind reflection or auto-discovery. ([[posts/writing-code-coding-agents-can-navigate]])
- Common hidden-dependency sites are factories, dependency-injection containers, route tables, event registries, serializers, and plugin lists. ([[posts/writing-code-coding-agents-can-navigate]])
- A signpost at a non-obvious wiring point should name the related symbol, registry, or owner. A comment such as "remember to update another file" will rot. ([[posts/writing-code-coding-agents-can-navigate]])
- Avoid a single giant service locator. A few explicit composition surfaces, each named for what it wires, are the post's preference. ([[posts/writing-code-coding-agents-can-navigate]])

## Tensions and open questions

> Maintainer note: The CodeCompass figures come from one FastAPI application and measure required-file access (ACS), not implementation correctness. The companion post gives the same numbers and defines ACS as the fraction of required files accessed. ([[sources/paipuru-codecompass-2026]])

> Maintainer note: The signpost and composition-root remedies are the post's own engineering inference. The CodeCompass study tested graph navigation, not these code-level practices. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: Harness-level graphs and code-level explicit wiring may overlap. The post presents both as responses to the same gap but does not say how to choose between them. ([[posts/writing-code-coding-agents-can-navigate]])

## Related

- [[concepts/agent-navigation]]
- [[concepts/harness-engineering]]
- [[concepts/executable-controls]]
- [[posts/writing-code-coding-agents-can-navigate]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
