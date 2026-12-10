A canonical owner is the one clearly responsible module for a shared rule, chosen when duplicated copies represent the same rule with the same reason to change.

## Definition

The post's term for "one clearly responsible module" for a clone group. A group earns a canonical owner when the copies share the same rule and the same reason to change; otherwise it stays duplicated with a recorded reason. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## What the blog says

- The guiding question shifts from "how do we remove this clone?" to where the responsibility should live. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Five questions decide it: would a rule change require editing every copy, is there a shared contract or only similar syntax, which layer should own the behavior, does extraction reduce how many facts the caller needs to know, and does it preserve authorization, isolation, and domain differences. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- When a service was duplicated between the web app and a package and both copies were the same rule, the package became the owner; shared types and date utilities followed. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Thin reexports kept old imports working as temporary facades, "not second implementations"; the rule itself existed in one place. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- The directory that looks like the owner may not hold the correct code: a package had fallen behind the web version, and a test of expected behavior failed until it was updated. The post's process writes a discriminating test before choosing the canonical implementation. See [[concepts/independent-test-oracle]]. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Payoff: on the next change the team knows where the shared rule lives and which tests describe it, instead of finding every copy and guessing which is current. ([[posts/turning-unknown-duplication-into-solid-architecture]])
- Ownership can be partial: in the API, shared context loading was extracted while authentication, role checks, rate limits, and mutations stayed in route handlers. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Tensions and open questions

- The post does not say how long the reexport facades stayed or whether consumer migration finished. ([[posts/turning-unknown-duplication-into-solid-architecture]])

> Maintainer note: the fourth question ("reduce how many facts the caller needs to know") matches one of the five extraction questions in [[concepts/discoverable-boundary]] from [[posts/writing-code-coding-agents-can-navigate]]. The posts do not reference each other.

## Related

- [[concepts/intentional-duplication]]
- [[concepts/discoverable-boundary]]
- [[concepts/smallest-coherent-change]]
- [[concepts/independent-test-oracle]]
- [[tools/jscpd]]
- [[tools/zod]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
