A small controlled trial on representative tasks to measure a coding tool's cost per accepted task before paying more.

## Definition

A pilot that replaces assumptions about acceptance, review, and rework with measured outcomes from your own tasks. Before the first run, fix the task, starting state, acceptance criteria, budget, and a maintainability check after a later change ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

## What the blog says

- One successful prompt cannot show acceptance rate, review and rework, or whether an upgrade pays for itself ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Steps: pick two or three task families (for example bug fixing, greenfield, migration); define acceptance outside the implementation environment with hidden tests in a separate checkout or runner; fix repository snapshot, packages, network policy, seed, and prompt; measure model, provider, harness, tokens, cache state, retries, agent time, review time, validation time, rework; re-run a subset with a new requirement; compare cost per accepted task ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- If full logging is not possible, start smaller: export the invoice, meter each task family, mark interrupted or abandoned sessions ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Missing evidence calls for a narrower pilot, not choice by intuition; discovery, architecture, mobile, embedded, SQL migrations, production behavior, and incident recovery need different acceptance criteria ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).
- Public studies give no universal productivity percentage, so measure duration, acceptance, review, and rework locally ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]).

> Maintainer note: [[concepts/fixed-workflow-baseline]] describes a similar staged trial (historical or synthetic cases, shadow mode, small live slice) for comparing an agent against a fixed workflow ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## Tensions and open questions

- The post gives no sample size or duration for a pilot.

> Maintainer note: The previous point is my observation, not a post claim. The suggested measures overlap with the team measures in [[concepts/human-oversight-of-agents]] (active work time, rework) ([[posts/human-approval-agent-workflows-evidence]]).

## Related

- [[concepts/cost-per-accepted-task]]
- [[concepts/agent-harness]]
- [[concepts/human-oversight-of-agents]]
- [[sources/becker-2025-early-2025-ai-developer-productivity]]
- [[sources/cui-2026-effects-generative-ai-high-skilled-work]]
- [[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]
- [[concepts/fixed-workflow-baseline]]
- [[concepts/delegated-work-evaluation]]
