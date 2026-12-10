Measuring delegated agent work by independently verified outcomes, adherence to authority and approval rules, and the cost of autonomy, over all in-scope requests.

## Definition

The evaluation answers three questions: did the system reach a verified outcome, did it stay within its authority and approval rules, and was the autonomy worth its cost in review, latency, and resources. The unit is one in-scope user goal ending in independently verified success, a correct handoff, or failure ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

## What the blog says

- Traces show how the system got there; the result is verified against the system of record, not the agent's report ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- τ-bench illustrates that a final state can look correct even when the agent skipped a required confirmation, so grade both outcome and authorization path ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Compare a fixed workflow, a bounded agent, and a human-assisted alternative on the same tasks and initial states, including ambiguity, policy boundaries, dependency failures, and cases where human judgment is correct ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Repeat trials when behavior varies; record model, policy, tool versions, and success criteria ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Compute metrics over all in-scope requests, or the agent can look better by declining hard cases ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Measures: verified completion without human intervention; all verified resolutions; unsafe attempts (rejected by policy) separate from unauthorized effects (that occurred); review load and completion time at median and 95th percentile including approval wait; cost per verified resolution with failed cases in the numerator ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Example: 100 requests, USD 240 total; 62 resolved alone, 18 with help, 20 unresolved: 62%, 80%, USD 3 per verified resolution ([[posts/how-much-autonomy-should-an-ai-agent-have]]).
- Report counts and task mix with percentages; zero observed violations is evidence about tested cases, not zero risk ([[posts/how-much-autonomy-should-an-ai-agent-have]]).

> Maintainer note: Cost per verified resolution has the same structure as [[concepts/cost-per-accepted-task]] ([[posts/the-cost-of-a-validated-task-with-ai-coding-agents]]): failed attempts stay in the numerator, only successes in the denominator. The posts use different success units ("verified resolution" vs. "accepted task").

> Maintainer note: The evaluation guidance likely also draws on [[sources/anthropic-2026-demystifying-evals-ai-agents]], listed only under References. Inferred.

## Tensions and open questions

> Maintainer note: The post does not say how many cases or trials suffice (my observation).

## Related

- [[concepts/cost-per-accepted-task]]
- [[concepts/coding-agent-pilot]]
- [[concepts/fixed-workflow-baseline]]
- [[concepts/human-oversight-of-agents]]
- [[sources/yao-2025-tau-bench]]
- [[sources/anthropic-2026-demystifying-evals-ai-agents]]
- [[posts/how-much-autonomy-should-an-ai-agent-have]]
