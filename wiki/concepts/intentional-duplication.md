Intentional duplication is a clone group kept in the codebase on purpose, with a recorded reason, because its copies serve different domains, roles, or control points.

## Definition

A duplicate that survives review because merging it would couple code that has different reasons to change, or hide a control that should stay visible. The post treats it as one of four outcomes for a clone group, with the others being a canonical owner, accepted boilerplate, and a false positive. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## What the blog says

- Similar code in different domains or roles is kept as intentional duplication. The post's example is mobile screens with their own state and navigation. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Repeated structure that keeps a control point explicit is accepted as boilerplate. The post's examples are API guards and role updates that should stay visible during an audit. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Textual similarity without shared responsibility is recorded as a false positive. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- A shared component full of callbacks would replace duplication with coupling, which the post does not count as an improvement. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The post says it could have forced the count down with more parameters and indirection. It judged that as hiding knowledge and making change harder. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The final report had 168 clones, each reviewed and classified. Authentication forms with different destinations were among those kept. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Every group needed a recorded decision. "Review later" was not one. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The post's test for sharing is whether the copies have the same reason to change, not whether they look alike. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Tensions and open questions

> Maintainer note: The post does not give a threshold for how many copies or how much similarity should trigger a decision. The 168 remaining is the post's count, not a target. ([[posts/turning-unknown-duplication-into-solid-architecture]])

> Maintainer note: The post says a duplication percentage "does not mean" removing it would cut maintenance cost by the same amount. The wiki's [[concepts/longitudinal-erosion]] concept treats duplication as a sign of structural erosion in agent-driven change. The two measure different things, and the wiki does not reconcile which should guide a team's threshold. ([[posts/turning-unknown-duplication-into-solid-architecture]], [[posts/how-to-build-a-reliable-coding-agent-harness]])

> Maintainer note: "Same reason to change" is the post's own criterion. It is not from a cited source, and the post does not say how to test it beyond reviewing the code and its history.

## Related

- [[concepts/canonical-owner]]
- [[concepts/longitudinal-erosion]]
- [[concepts/hidden-dependencies]]
- [[tools/jscpd]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
