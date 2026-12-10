A canonical owner is the one module that holds a shared rule, so a change to that rule is made in one place and the consumers change through it.

## Definition

The single place where a rule lives after duplicated copies are consolidated. The post applies it only when copies share the same rule and the same reason to change. Thin reexports may remain at old import paths, but they are facades, not second implementations. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## What the blog says

- A clone group with the same rule and the same reason to change gets a canonical owner. Other outcomes are intentional duplication, accepted boilerplate, or a false positive. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The owner question is "Which layer should own this behavior?" and whether the extraction reduces the facts a caller needs to know. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Fourteen Zod-schema clones were resolved by moving the missing contracts into the package that already owned the shared validation contracts. The web copies were removed. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Shared types and date utilities followed the same path as the validation schemas. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Thin reexports kept old imports working while consumers migrated, and the validation rule itself existed in one place. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- A package was not automatically the right owner. A test of the expected behavior failed against it, because its implementation had fallen behind the web application. The package was brought up to date before consumers moved. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- In an API migration, shared lookup and loading code was extracted, while authentication, role checks, and mutations stayed in route handlers, where they could still be audited. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Tensions and open questions

> Maintainer note: The post does not say how to choose between copies when they disagree. The package example shows that the candidate owner can be the stale copy, so an owner has to be verified, not assumed. ([[posts/turning-unknown-duplication-into-solid-architecture]])

> Maintainer note: The post says application and package boundaries still apply, but it does not describe the dependency direction it used. The wiki does not infer one from the post.

> Maintainer note: The owner rule is the post's own decision procedure. The post cites no study, and the Zod counts are not checked against the repository.

## Related

- [[concepts/intentional-duplication]]
- [[concepts/independent-oracle]]
- [[concepts/hidden-dependencies]]
- [[tools/jscpd]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
- [[posts/writing-code-coding-agents-can-navigate]]
