Stop conditions are the explicit, checkable rules that end an agent loop: success, failure, budget exhaustion, or unclear progress.

## Definition

Rules a loop can evaluate to decide that it should halt. The post treats a loop without one as "a billing and risk machine" rather than autonomy. ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- A loop should stop when its success condition is met. The condition must be evaluable: "improve quality" is weak, and a list of acceptance criteria plus a named test command is strong. ([[posts/hype-check-on-loop-engineering]])
- A loop should stop when a failure condition is met, such as the same test failing after several different attempts, or a fix that changes a public API. ([[posts/hype-check-on-loop-engineering]])
- A loop should stop when its budget is exhausted. Budget covers tokens, wall-clock time, iterations, files changed, CI minutes, external API calls, and human review time. ([[posts/hype-check-on-loop-engineering]])
- A loop should stop when progress becomes ambiguous, meaning it cannot explain what improved in the last iteration. ([[posts/hype-check-on-loop-engineering]])
- The post gives a sample operational contract: continue while each iteration makes measurable progress; stop after 5 iterations, 30 minutes, 5 changed files, or one iteration with no progress; pause for changes to public APIs, tests, auth, payments, migrations, or production credentials. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: The numeric limits in the sample contract are illustrative. The post gives no basis for them.

- The post does not say how to measure "measurable progress" for tasks without a clear test signal. Not verified.

## Related

- [[concepts/loop-engineering]]
- [[concepts/closed-and-open-loops]]
- [[concepts/loop-failure-modes]]
- [[posts/hype-check-on-loop-engineering]]
