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
- The Sentry triage pilot pauses or returns to report-only mode if a secret or personal data leaks, more than one PR appears per repository per cycle, precision stays below 50%, investigations lack evidence, over half the PRs need substantial rewrites, review exceeds a manual fix, branch protection must be weakened, preview APIs churn, or cost exceeds budget. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- It fails closed: if Sentry, selection, authentication, or deduplication fails, no task is created and no agent starts. Its budgets include one run, one Copilot session, and one draft PR per repository per week, plus timeouts and cooldowns. ([[posts/automating-weekly-sentry-triage-github-actions-copilot]])
- Proposed agent interrupt criteria: a change in scope, access to data outside the task, a request for more permission, or inability to verify an important condition; offered for teams to evaluate, not as a demonstrated checklist. See [[concepts/intervention-points]]. ([[posts/human-approval-agent-workflows-evidence]])
- The software factory allows one automatic repair attempt per PR, only when the triggering evidence matches the current commit; a failed repair, no patch, or a mismatch leaves the decision with the maintainer. ([[posts/software-factory-with-github-actions]])
- The autonomy post's stop conditions: finish with verified evidence, wait for a specific fact or approval, or close with a reason when the budget expires or the action is out of scope. It separates execution budgets (six tool calls, 30 seconds) from business limits and tracks the approval deadline separately. See [[concepts/delegation-contract]]. ([[posts/how-much-autonomy-should-an-ai-agent-have]])

## Tensions and open questions

> Maintainer note: the specific limits (5 iterations, 30 minutes, 5 files) are an illustrative example, not a recommendation backed by measurement.

> Maintainer note: the Sentry triage post applies stop conditions to a whole pilot program rather than to iterations of one agent loop. The post never uses the word "loop"; the link is my synthesis.

## Related

- [[concepts/closed-and-open-loops]]
- [[concepts/loop-engineering]]
- [[concepts/loop-failure-modes]]
- [[concepts/loop-metrics]]
- [[concepts/executable-controls]]
- [[concepts/progressive-rollout]]
- [[posts/automating-weekly-sentry-triage-github-actions-copilot]]
- [[concepts/intervention-points]]
- [[posts/human-approval-agent-workflows-evidence]]
- [[concepts/software-factory]]
- [[posts/software-factory-with-github-actions]]
- [[concepts/delegation-contract]]
- [[concepts/durable-run-state]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
