Loop failure modes are recurring ways agent loops go wrong even when each step looks reasonable.

## Definition

Patterns the post lists as typical failures of loops, with the fix the post recommends for repeated failures. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Goal drift: the loop changes adjacent behavior to make an error disappear. ([[posts/hype-check-on-loop-engineering]])
- Verification theater: commands run, but they do not prove the goal (a passing build does not prove a migration kept behavior). ([[posts/hype-check-on-loop-engineering]])
- Scope creep by iteration: each change is small, but the diff crosses modules, adds dependencies, or changes behavior outside the task. ([[posts/hype-check-on-loop-engineering]])
- Self-confirming review: the same agent creates, reviews, and approves the change. ([[posts/hype-check-on-loop-engineering]])
- Cost blindness: long loops repeat small mistakes at high cost. Token budgets, iteration caps, and no-progress checks are required. ([[posts/hype-check-on-loop-engineering]])
- Permission mismatch: the loop has more access than the task needs, which exposes prompt injection, tool misuse, and secrets. ([[posts/hype-check-on-loop-engineering]])
- The post proposes six metrics to catch these failures: completion rate, halt quality, cost per completed task, review burden, comprehension debt, and failure concentration. It reports no measured values. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: The failure modes are the post's own list. The post gives no frequency or incident data for any of them.

## Related

- [[concepts/maker-checker-verifier]]
- [[concepts/stop-conditions]]
- [[concepts/safe-execution]]
- [[concepts/harness-engineering]]
- [[posts/hype-check-on-loop-engineering]]
