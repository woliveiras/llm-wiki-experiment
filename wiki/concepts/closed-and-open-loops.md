Closed loops have a constrained path and checkable outputs; open loops explore more widely and produce output that needs human interpretation.

## Definition

- Closed loop: the loop's allowed scope, required checks, iteration count, budget, and escalation points are defined in advance.
- Open loop: the agent has a wider search space, and its output (options, trade-offs, drafts) depends on judgment. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Closed loops are the right default for production engineering. ([[posts/hype-check-on-loop-engineering]])
- A test repair loop is a closed loop. A dependency upgrade loop can be closed if the package set, test commands, rollback plan, and maximum diff size are defined. ([[posts/hype-check-on-loop-engineering]])
- A research loop that compares design options is more open and harder to bound. Its output should be options and evidence, not mergeable code. ([[posts/hype-check-on-loop-engineering]])
- The post says the distinction is about verifiability: closed loops work when a stable rubric can judge the output. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: The post gives no threshold for when a loop stops being closed. The distinction is a judgment in the post, not a test.

## Related

- [[concepts/loop-engineering]]
- [[concepts/stop-conditions]]
- [[posts/hype-check-on-loop-engineering]]
