Stop conditions and budget limits define when an agent loop must halt, pause, or escalate.

## Definition

The rules a loop evaluates each iteration to decide whether to continue. The post compares them to an operational contract and says a loop that cannot halt is "a billing and risk machine". ([[posts/hype-check-on-loop-engineering]])

## What the blog says

- Four stopping rules: success met, failure met, budget exhausted, progress ambiguous. Teams most often forget the ambiguous-progress rule. ([[posts/hype-check-on-loop-engineering]])
- Success must be evaluable. "Improve quality" is weak. Named acceptance criteria, a passing test command, and a bounded diff are strong. ([[posts/hype-check-on-loop-engineering]])
- Failure triggers include the same test failing after three attempts, a diff over the agreed size, needing credentials outside the sandbox, or changing a declared out-of-scope public contract. ([[posts/hype-check-on-loop-engineering]])
- Budget covers more than money: tokens, wall-clock time, iterations, files changed, CI minutes, external API calls, and human review time. ([[posts/hype-check-on-loop-engineering]])
- Example contract: stop after 5 iterations, 30 minutes, 5 changed files, or one iteration without measurable progress. Pause on public API changes, weakened tests, auth, payments, migrations, credentials, or new production dependencies. ([[posts/hype-check-on-loop-engineering]])
- Most loop failures are mundane, not dramatic. ([[posts/hype-check-on-loop-engineering]])

## Tensions and open questions

> Maintainer note: the specific limits (5 iterations, 30 minutes, 5 files) are an illustrative example, not a recommendation backed by measurement.

## Related

- [[concepts/closed-and-open-loops]]
- [[concepts/loop-engineering]]
- [[concepts/loop-failure-modes]]
- [[concepts/loop-metrics]]
- [[concepts/executable-controls]]
