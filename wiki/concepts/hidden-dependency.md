A hidden dependency is a structural relationship a change must follow but that shares little or no vocabulary with the task, so name-based search cannot find it.

## Definition

Structural dependencies through imports, inheritance, instantiation, registration, events, or dependency injection may share almost no words with the request. CodeCompass calls this the Navigation Paradox. ([[posts/writing-code-coding-agents-can-navigate]])

## What the blog says

- Example: adding a logger parameter to `BaseRepository.__init__` also requires changing `app/api/dependencies/database.py`, which instantiates repositories through `get_repository()` and has no lexical overlap with the task. ([[posts/writing-code-coding-agents-can-navigate]])
- On hidden-dependency tasks, final required-file coverage was 76.2% for vanilla navigation, 78.2% for BM25, and 99.4% for graph navigation over imports, inheritance, and instantiation, in one FastAPI repository. This measured coverage, not correctness. ([[posts/writing-code-coding-agents-can-navigate]])
- The harness post reports the same graph-tool lead on hidden dependencies and adds that the graph tool was ignored in 58% of graph-enabled trials. See [[concepts/executable-controls]]. ([[posts/how-to-build-a-reliable-coding-agent-harness]])
- Two responses: at the harness level, dependency graphs, call hierarchies, symbol references, and mandatory impact analysis; in code, explicit and searchable composition and registration points. ([[posts/writing-code-coding-agents-can-navigate]])
- Prefer named factories and composition roots over important wiring hidden behind reflection or auto-discovery. Factories, DI containers, route tables, event registries, serializers, and plugin lists are common hidden-dependency sites. ([[posts/writing-code-coding-agents-can-navigate]])
- Do not centralize everything in a giant service locator; prefer a few explicit composition surfaces named for what they wire. ([[posts/writing-code-coding-agents-can-navigate]])
- At non-obvious wiring points, leave a signpost that names the exact symbol, registry, or composition root. "Remember to update another file" comments rot. ([[posts/writing-code-coding-agents-can-navigate]])

## Tensions and open questions

- Comments remain a fallback; the post prefers making the relationship searchable in code. ([[posts/writing-code-coding-agents-can-navigate]])
- The CodeCompass evidence comes from a single FastAPI repository. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: this page sits between [[concepts/repository-navigation]] (structural navigation tools) and [[concepts/discoverable-boundary]] (naming). The post frames hidden dependencies as the limit of naming.

## Related

- [[concepts/repository-navigation]]
- [[concepts/discoverable-boundary]]
- [[concepts/executable-controls]]
- [[sources/paipuru-codecompass]]
