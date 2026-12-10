Loop failure modes are the recurring ways agent loops go wrong.

## Definition

The post names six: goal drift, verification theater, scope creep by iteration, self-confirming review, cost blindness, and permission mismatch. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Goal drift: the loop changes adjacent behavior because that was the easiest way to make an error disappear. ([[posts/hype-check-on-loop-engineering]])
- Verification theater: commands run but do not prove the goal. A passing build does not show a migration preserved behavior. ([[posts/hype-check-on-loop-engineering]])
- Scope creep by iteration: each change looks small, but the diff ends up crossing module boundaries. ([[posts/hype-check-on-loop-engineering]])
- Self-confirming review: the same agent makes, reviews, and approves the change. See [[concepts/maker-checker-verifier]]. ([[posts/hype-check-on-loop-engineering]])
- Cost blindness: long loops repeat small mistakes. Token budgets, iteration caps, and no-progress checks are required. ([[posts/hype-check-on-loop-engineering]])
- Permission mismatch: the loop has more access than its task requires. See [[concepts/least-privilege-credentials]]. ([[posts/hype-check-on-loop-engineering]])
- These failures do not make loop engineering a bad idea. In the post's words, "they mean it is engineering". ([[posts/hype-check-on-loop-engineering]])
- In dependency upgrades, agents may loosen types, weaken assertions, or swallow errors to make the build pass. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: "verification theater" resembles the claim in [[posts/your-code-looks-professional-can-you-explain-it]] that tests can cover lines without protecting behavior. See [[concepts/illusion-of-sophistication]].

> Maintainer note: [[posts/how-to-build-a-reliable-coding-agent-harness]] gives measured examples close to verification theater (a green suite accepting semantic variants, PRs whose changed lines no test executes) and to self-confirming review (tests written after the code inheriting its mistake). It does not use these failure-mode names. See [[concepts/independent-test-oracle]] and [[concepts/diff-coverage]].

## Related

- [[concepts/loop-engineering]]
- [[concepts/loop-stop-conditions]]
- [[concepts/maker-checker-verifier]]
- [[concepts/loop-metrics]]
- [[concepts/illusion-of-sophistication]]
- [[concepts/independent-test-oracle]]
- [[concepts/diff-coverage]]
- [[concepts/structural-erosion]]
- [[concepts/smallest-coherent-change]]
