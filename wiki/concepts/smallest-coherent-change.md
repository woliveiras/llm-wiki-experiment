The smallest coherent change puts all required behavior behind the right existing boundary, without adjacent cleanup or speculative abstraction.

## Definition

"Smallest change" is easy to misread as "fewest changed lines." The post's target is the smallest coherent change: all required behavior behind the right existing boundary, without adjacent cleanup or abstractions for hypothetical requirements. ([[posts/writing-code-coding-agents-can-navigate]])

## What the blog says

- It avoids two navigation regressions: opportunistic refactoring that changes unrelated names and locations, and speculative layers that add files and indirection before a stable concept exists. ([[posts/writing-code-coding-agents-can-navigate]])
- When the current boundary cannot express the behavior safely, the change may include a refactor. The agent should explain which responsibility moves, what contract appears, and how the new name improves discovery; "the function was long" is not enough. ([[posts/writing-code-coding-agents-can-navigate]])
- The post's sample AGENTS.md rules include making the smallest coherent change and keeping one behavior's change surface cohesive. ([[posts/writing-code-coding-agents-can-navigate]])
- The Sentry triage post's Copilot instructions ask for "the smallest repository-local change" that addresses the root cause, plus a regression test that fails without the fix. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- The clone-review post refactored one cohesive family of clones per batch, with small commits so a bad decision could be reverted without unrelated work. ([[posts/turning-unknown-duplication-into-solid-architecture]])

## Tensions and open questions

- The post presents this as an engineering hypothesis; no cited study evaluated it. ([[posts/writing-code-coding-agents-can-navigate]])

> Maintainer note: this is close to the "scope creep by iteration" failure mode in [[concepts/loop-failure-modes]] and to the checker's job of flagging scope expansion in [[concepts/maker-checker-verifier]]. The posts do not connect them.

> Maintainer note: the Sentry post says "smallest" without the "coherent" qualifier; it does not address the fewest-lines misreading this concept warns about.
> Maintainer note: the clone-review post's warning against generic helpers and option-heavy components echoes this page's warning against speculative abstraction, applied to deduplication rather than feature work. The posts do not connect them.

## Related

- [[concepts/discoverable-boundary]]
- [[concepts/loop-failure-modes]]
- [[concepts/maker-checker-verifier]]
- [[concepts/structural-erosion]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/canonical-owner]]
- [[posts/turning-unknown-duplication-into-solid-architecture]]
