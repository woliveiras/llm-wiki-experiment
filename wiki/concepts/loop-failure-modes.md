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
- A green suite can accept plausible semantic mistakes. At least one semantic variant survived in 385 of 500 SWE-bench Verified instances (77.0%), so a passing check does not establish the intended behavior. ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[concepts/mutation-testing]])
- Instructions are not controls. In CodeCompass, a tool the prompt told the agent to use was ignored in 58% of graph-enabled trials, which is the same gap as "the workflow was requested but did not happen." ([[posts/how-to-build-a-reliable-coding-agent-harness]], [[concepts/executable-controls]])

## Tensions and open questions

> Maintainer note: The failure modes are the post's own list. The post gives no frequency or incident data for any of them.

> Maintainer note: The reliable-harness post's evidence comes from benchmark suites and tool-adoption experiments, not from loop runs. It supports the verification-theater and skipped-step failure modes indirectly. It does not measure loop failures.

## Related

- [[concepts/maker-checker-verifier]]
- [[concepts/stop-conditions]]
- [[concepts/safe-execution]]
- [[concepts/harness-engineering]]
- [[concepts/independent-oracle]]
- [[concepts/executable-controls]]
- [[concepts/mutation-testing]]
- [[posts/hype-check-on-loop-engineering]]
- [[posts/how-to-build-a-reliable-coding-agent-harness]]
